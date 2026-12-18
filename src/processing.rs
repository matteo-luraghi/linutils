use crate::{
    config::{load_config, Distro},
    tui::ProcessItem,
};
use std::{
    fs, io,
    process::{Command, Stdio},
    sync::{Arc, Mutex},
    thread,
};

/// Grant sudo access to linutils
pub fn get_sudo_access() -> std::io::Result<String> {
    let output = Command::new("sh")
        .arg("-c")
        .arg("sudo echo")
        .output()
        .expect("Failed to get sudo access");

    if output.status.success() {
        return Ok("Starting Linutils...".to_string());
    } else {
        return Err(io::Error::new(
            io::ErrorKind::PermissionDenied,
            "Failed to get sudo access",
        ));
    }
}

/// Refresh cached sudo credentials non-interactively during long runs
pub fn refresh_sudo_access() {
    let _ = Command::new("sudo")
        .args(["-n", "-v"])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status();
}

/// Try to install the package using the package manager of the selected distro
fn default_installation(
    distro: String,
    package: String,
    config_distros: Vec<Distro>,
) -> Result<String, String> {
    // find the correct package manager for the selected distro
    let package_manager = match config_distros
        .iter()
        .find(|d| d.name == distro)
        .map(|d| d.package_manager.clone())
    {
        Some(p) => p,
        None => return Err("Distro not supported".to_string()),
    };

    let output = Command::new("sh")
        .arg("-c")
        .arg(format!("sudo {} install {} -y", package_manager, package))
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .output()
        .map_err(|e| format!("Failed to install package {}: {}", package, e))?;

    if output.status.success() {
        Ok(format!("Package {} installed successfully", package))
    } else {
        Err(format!(
            "Error installing package {} {:?}",
            package,
            String::from_utf8_lossy(&output.stderr)
        ))
    }
}

/// Run a script in the commands directory under its distro directory
fn exec_script(distro: String, script_name: String) -> Result<String, String> {
    let output = Command::new("sh")
        .arg("-c")
        .arg(format!("./src/commands/{}/{}", distro, script_name))
        .stdin(Stdio::null())
        // do not print the command's output on stdout
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .output()
        .map_err(|e| format!("Failed to execute script {}: {}", script_name, e))?;

    if output.status.success() {
        Ok(format!("Script {} executed correctly", script_name))
    } else {
        Err(format!(
            "Error executing script {} {:?}",
            script_name,
            String::from_utf8_lossy(&output.stderr)
        ))
    }
}

/// Get all the files in a directory
fn get_files_in_directory(path: &str) -> io::Result<Vec<String>> {
    let entries = fs::read_dir(path)?;

    let file_names: Vec<String> = entries
        .filter_map(|entry| {
            let path = entry.ok()?.path();
            if path.is_file() {
                path.file_name()?.to_str().map(|s| s.to_owned())
            } else {
                None
            }
        })
        .collect();

    Ok(file_names)
}

/// Check if a specific script is present
fn is_script_present(scripts: &io::Result<Vec<String>>, script: String) -> bool {
    let target = format!("{}.sh", script);
    match scripts {
        Ok(vec) => vec.iter().any(|file| file == &target),
        Err(_) => false,
    }
}

/// Run all scripts in a Vector, serialized across a shared lock so package managers do not collide
pub fn run_all(mut packages: Vec<String>, distros: Vec<String>) -> Vec<ProcessItem> {
    let config = load_config("./src/config.toml");

    // Run base system setup before other packages if selected
    packages.sort_by_key(|p| if p == "setup" { 0 } else { 1 });

    // get the only distro selected
    let distro = distros.get(0).unwrap();

    // get all the available scripts
    let scripts = get_files_in_directory(format!("src/commands/{}/", distro).as_str());

    // save each thread's handle in a vector
    let mut process_items = vec![];

    // share the distros and execution lock across worker threads
    let distros_arc = Arc::new(config.distros);
    let exec_lock = Arc::new(Mutex::new(()));

    for package in packages {
        let package_thread = package.clone();
        let distro_thread = distro.clone();
        let lock_clone = Arc::clone(&exec_lock);
        let handle;
        // check if installation script is present
        if is_script_present(&scripts, package.clone()) {
            // use the specific script
            handle = thread::spawn(move || {
                let _guard = lock_clone.lock().unwrap_or_else(|e| e.into_inner());
                exec_script(distro_thread, package_thread + ".sh")
            });
        } else {
            // safely clone the distros vector
            let distros_arc_clone = Arc::clone(&distros_arc);
            handle = thread::spawn(move || {
                let _guard = lock_clone.lock().unwrap_or_else(|e| e.into_inner());
                // use the default installation via package manager
                default_installation(distro_thread, package_thread, distros_arc_clone.to_vec())
            });
        }

        let process_item = ProcessItem {
            name: package,
            handle: Some(handle),
            wheel: '|',
            is_finished: false,
            error_message: "".to_string(),
        };

        process_items.push(process_item);
    }

    process_items
}

#[test]
fn test_run_all() {
    let packages = vec!["test".to_string(), "bad-test".to_string()];
    let distros = vec!["test".to_string()];

    let result = run_all(packages.clone(), distros);

    let mut i = 0;
    for item in result {
        assert_eq!(item.name, packages.get(i).unwrap().clone());
        assert_eq!(item.wheel, '|');
        assert_eq!(item.is_finished, false);
        assert_eq!(item.error_message, "".to_string());
        i += 1;
    }
}

#[test]
fn test_exec_script() {
    let scripts = ["test.sh", "bad-test.sh"];
    let expected_outputs = [
        Ok("Script test.sh executed correctly".to_string()), 
        Err("Error executing script bad-test.sh \"test crushed\\n\"".to_string())];
    let mut outputs: Vec<Result<String, String>> = vec![];

    for script in scripts {
        let output = exec_script("_tests".to_string(), script.to_string());
        outputs.push(output);
    }

    let mut i = 0;
    for output in outputs {
        assert_eq!(output, expected_outputs[i]);
        i += 1;
    }
}
