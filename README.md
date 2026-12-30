Windows Telemetry – SOC Project 2027

Intern ID: 2401
Module: Windows Telemetry
Platform: Windows 11 Virtual Machine

1. Project Overview

This module collects Windows security telemetry using Sysmon and Windows Event Logs for the SOC platform.

2. Tools Used

- Windows 11
- Oracle VirtualBox
- Sysmon
- Windows PowerShell
- GitHub

3. Implementation

- Installed and configured Sysmon.
- Verified that the Sysmon64 service is running.
- Collected events from Microsoft-Windows-Sysmon/Operational.
- Generated Windows telemetry in JSON format.
- Exported 100 sample records.
- Validated the JSON file successfully.

4. JSON Fields

The exported telemetry contains:

- timestamp
- host
- source_ip
- username
- event_type
- event_id
- process
- command_line

5. Validation

- Sysmon service status checked.
- Windows Sysmon events verified.
- JSON syntax validated successfully.
- Total records: 100.

6. Current Status

Initial Windows telemetry implementation completed.

Pending:

- Wazuh Agent installation and configuration.
- Integration with the main SOC platform.
- End-to-end testing.
- Final documentation and evidence.

7. Output

File: "windows_telemetry.json"

This file contains the exported Windows telemetry records.

8. Repository


## 3. Windows Telemetry Collection

- Sysmon collects Windows security events.
- PowerShell script collects the latest 100 Sysmon events.
- Events are converted into JSON format.
- Output file: windows_telemetry.json

## 4. Execution

Run PowerShell as Administrator:

Set-ExecutionPolicy -Scope Process Bypass -Force
.\collect_windows_telemetry.ps1

