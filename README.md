
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20Windows-blue)
![Security](https://img.shields.io/badge/security-CrowdStrike-red)
![Automation](https://img.shields.io/badge/automation-Bash%20%7C%20PowerShell-green)
![Status](https://img.shields.io/badge/status-Active-success)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

# falcon-diagnostic

Advanced diagnostic and troubleshooting toolkit for CrowdStrike Falcon Sensor on Linux and Windows systems.

This project provides automated health checks, log collection, connectivity validation, and agent diagnostics for CrowdStrike environments.

> ⚠️ This is an **unofficial community tool** and is **not affiliated with or supported by CrowdStrike**.


## Purpose

- Speed up Falcon troubleshooting
- Standardize diagnostic collection
- Reduce time-to-resolution for support cases
- Provide SOC-ready diagnostic artifacts


## Features

### Lite Edition (Public)

#### Core Diagnostics
- Falcon sensor service status check
- Agent version detection
- Basic connectivity validation
- Limited log collection
- Basic ZIP packaging
- OS & kernel information
- Host ID detection

✔️ Safe for public GitHub  
✔️ No destructive actions  
✔️ No uninstall / maintenance operations  


### Pro Edition (Private)

> Available upon request — see **Contact** section below.

#### Advanced Diagnostics
- Full Falcon log collection
- ZIP size control (max size limit)
- Falcon backend connectivity tests
- Sensor heartbeat validation
- Agent ID & CID verification
- Policy assignment validation
- Maintenance token validation
- Detection health review
- Kernel module validation (Linux)
- Windows driver health checks

#### Performance & Stability Tests
- CPU & RAM usage monitoring
- Sensor performance impact analysis
- Disk I/O impact checks
- Long-running sensor health tests

#### Optional Functions
- Sensor uninstall (token protected)
- Install-only mode
- Wait timers
- Colorized logging
- Multiple tag support
- Structured output (JSON / CSV / YAML)


## Installation

### Linux
```bash
sudo chmod +x falcon_diagnostic_lite.sh
sudo ./falcon_diagnostic_lite.sh --help
```

### Windows (PowerShell)
```PowerShell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\falcon_diagnostic_lite.ps1 -Help
```


## Usage

### Linux
```bash
sudo ./falcon_diagnostic_lite.sh
```

### Windows
```PowerShell
.\falcon_diagnostic_lite.ps1
```


## Output Locations

### Linux
```text
/tmp/falcon-diagnostic/
```

### Windows
```text
C:\ProgramData\CrowdStrike\Diagnostics\
```

## Lite vs Pro Comparison
| Feature                     | Lite        | Pro     |
| --------------------------- | ----------- | ------- |
| Service status check        | ✅          | ✅      |
| Agent version detection     | ✅          | ✅      |
| Basic log collection        | ⚠️ Limited  | ✅ Full |
| ZIP size control            | ❌          | ✅      |
| Backend connectivity tests  | ❌          | ✅      |
| Sensor heartbeat validation | ❌          | ✅      |
| Policy validation           | ❌          | ✅      |
| Performance monitoring      | ❌          | ✅      |
| Maintenance token handling  | ❌          | ✅      |
| Uninstall support           | ❌          | ✅      |
| JSON / CSV / YAML export    | ❌          | ✅      |
| Colorized logging           | ❌          | ✅      |

## Pro-Only Features

- Full Falcon log collection
- ZIP size limit enforcement
- Backend connectivity validation
- Sensor heartbeat checks
- CID validation
- Policy assignment verification
- Maintenance token validation
- Uninstall (token-protected)
- Install-only mode
- Performance testing (CPU/RAM/IO)
- Long-running stability checks
- JSON / CSV / YAML export
- Colorized logging
- SOC-ready structured output
- Support + updates


## Pro Version Access

- The Pro edition is intentionally not included in this repository.
- If you need:
    * Full diagnostics
    * Enterprise-grade troubleshooting
    * Custom automation
    * SOC / IR enhancements
    * CrowdStrike or other security tooling automation
- Contact:
    * Email: cloudsecprotools@gmail.com
    * GitHub: https://github.com/cloudsecprotools-ctr


## License
- MIT License — see LICENSE file.


## Contributing
- Contributions, feature requests, and improvements are welcome.
- Please see CONTRIBUTING.md.

## Disclaimer
- ❌ Not affiliated with CrowdStrike
- ❌ Not officially supported
- ✅ Intended for internal diagnostics and automation