$logName = "Microsoft-Windows-Sysmon/Operational"
$output = "$PSScriptRoot\windows_telemetry.json"

$events = Get-WinEvent -LogName $logName -MaxEvents 100

$records = foreach ($event in $events) {
    $xml = [xml]$event.ToXml()
    $data = @{}

    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = $item.'#text'
    }

    [PSCustomObject]@{
        timestamp   = $event.TimeCreated.ToUniversalTime().ToString("o")
        host        = $event.MachineName
        source_ip   = $null
        username    = $data["User"]
        event_type  = $event.Id
        event_id    = $event.Id
        process     = $data["Image"]
        command_line = $data["CommandLine"]
    }
}

$records | ConvertTo-Json -Depth 5 | Set-Content $output -Encoding UTF8
Write-Host "Export completed: $($records.Count) records"
Write-Host "Output: $output"