# Bash Scripting and Linux Automation

## Project Overview

This project demonstrates practical Bash scripting and Linux automation techniques applicable to system administration and DevOps environments.

The project focuses on automated directory and file management, system health monitoring, reusable functions, input validation, error handling and repository organization.

## Project Objectives

- Automate repetitive Linux administration tasks.
- Develop idempotent Bash scripts.
- Monitor system resources against defined thresholds.
- Implement modular and reusable functions.
- Apply defensive scripting practices.
- Validate user inputs and prevent unsafe file operations.
- Handle script interruptions and temporary-file cleanup.

## Tools and Technologies

- Ubuntu Linux
- Bash
- Git and GitHub
- Linux command-line utilities
- Regular expressions

## Scripts and Functionality

| Script | Description |
|---|---|
| directory_setup.sh | Automates nested directory and file creation using timestamps and conditional checks. |
| system_health.sh | Monitors CPU, memory, disk utilization and system processes. |
| system_health_modular.sh | Refactors system monitoring logic into reusable functions. |
| lib/common.sh | Provides shared logging, directory creation, file creation and threshold-checking functions. |
| safe_automation.sh | Implements input validation, defensive settings, interruption handling and safe file creation. |

## Key Concepts Demonstrated

### Idempotency

Conditional checks and mkdir -p are used to ensure that scripts can be executed repeatedly without unnecessarily duplicating directories or overwriting existing files.

### System Health Monitoring

System metrics are collected using top, free, df, ps and uptime. CPU, memory and disk usage are compared against predefined thresholds.

### Modular Programming

Reusable functions are maintained in an external function library and imported into scripts using the source command.

### Defensive Scripting

The project uses set -euo pipefail, regular expressions, exit codes, temporary files and trap handlers to improve reliability and safety.

## Execution Instructions

Grant execution permissions to the scripts:

    chmod +x scripts/*.sh

Run directory automation:

    ./scripts/directory_setup.sh

Run system health monitoring:

    ./scripts/system_health.sh

Run modular system monitoring:

    ./scripts/system_health_modular.sh

Run safe automation:

    ./scripts/safe_automation.sh

## Exit Codes

- 0: Successful execution or healthy monitored resources.
- 1: Warning condition, invalid input or handled failure.
- 2: Metric collection failure in the modular monitor.
- 130: Script interrupted using Ctrl+C.
- 143: Script terminated using SIGTERM.

## Testing and Evidence

Execution screenshots are maintained in the screenshots directory. Generated files and system health reports are maintained in the artifacts directory.

Testing covers repeated script execution, resource threshold warnings, valid and invalid user inputs, file overwrite prevention and interruption handling.

## Learning Summary

This project provides practical experience in Bash scripting, Linux automation and defensive programming. It demonstrates how reusable functions, conditional statements, system utilities and error-handling mechanisms can be combined to automate routine system administration and DevOps tasks.
:::Populate your docs/notes.md
Use this file to document your observations, troubleshooting and results.
:::writing{variant="document" id="82402"}
# Project Notes and Technical Observations

## Task 1: Directory and File Automation

The directory automation script uses mkdir -p to create nested directories and conditional statements to check whether files already exist.

Daily timestamps are used to organize generated files and backups.

**Test performed:** Execute the script twice on the same day.

**Expected result:** Existing files are preserved, and no duplicate directories are created.

**Actual result:** To be recorded after testing.

## Task 2: System Health Monitoring

System metrics are collected using top, free, df, ps and uptime.

The configured warning thresholds are:

- CPU: 80%
- Memory: 80%
- Disk: 85%

**Test performed:** Execute the script under normal conditions and temporarily reduce a threshold to trigger a warning.

**Expected result:** Exit code 0 under healthy conditions and exit code 1 when a threshold is reached or exceeded.

**Actual result:** To be recorded after testing.

## Task 3: Modular Programming

Repeated operations are extracted into reusable functions. The common.sh library is imported using the source command.

Function arguments and local variables improve code readability and maintainability.

**Actual result:** To be recorded after testing.

## Task 4: Input Validation and Safety

Regular expressions are used to reject empty inputs, unsafe paths and unsupported special characters.

Defensive Bash settings and trap handlers are implemented to manage failures and interruptions.

**Actual result:** To be recorded after testing.

## Troubleshooting

Record any errors encountered, their causes and the corrective actions taken during implementation.
