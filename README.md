# System Monitor

A Bash-based system monitoring tool designed to display system information and monitor running processes on Linux.

## Overview

System Monitor is a command-line project built with Bash scripting. It provides useful system information and process management features through an interactive terminal interface.

## Features

- Display system information.
- Monitor running processes.
- Display processes belonging to the current user.
- Display all running processes.
- Show selected process information.
- Search for processes by name.
- Terminate a selected process after confirmation.
- Generate system and process reports automatically.

## Project Structure

```text
system-monitor/
├── system-monitor.sh
├── reports/
│   ├── processes/
│   └── system/
└── .gitignore
```

The `reports/` directories are created automatically by the script when needed.

## Requirements

- Linux
- Bash
- Standard Linux command-line utilities

## Usage

1. Clone the repository:

```bash
git clone https://github.com/zakariasoudani/system-monitor.git
```

2. Navigate to the project directory:

```bash
cd system-monitor
```

3. Run the script:

```bash
bash system-monitor.sh
```

## Reports

The script generates reports in:

- `reports/system/` — System information reports.
- `reports/processes/` — Process monitoring reports.

## Technologies Used

- Bash
- Linux
- Linux process management utilities
- Command-line tools

## Learning Objectives

This project was built to practice:

- Bash scripting and functions.
- Variables and command substitution.
- Conditional statements and loops.
- Process monitoring and management.
- Input validation and error handling.
- File and directory management.
- Output redirection and report generation.

## Author

Zakaria Soudani

GitHub: [zakariasoudani](https://github.com/zakariasoudani)
