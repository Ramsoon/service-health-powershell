# Script: MonitorAndRestartService.ps1
# Description: Continuously checks a specific Windows service every 5 minutes.
# If it's stopped, the script restarts it and logs the action.

$serviceName = "Spooler"   # Windows Print Spooler Service
$logFile = "C:\Logs\ServiceMonitor.log"

while ($true) {

    # Check if the service exists
    $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

    if ($null -eq $service) {
        Write-Output "[$(Get-Date)] Service '$serviceName' not found." | Out-File -Append $logFile
    } else {

        # Check service status
        if ($service.Status -ne 'Running') {
            Write-Output "[$(Get-Date)] Service '$serviceName' is NOT running. Restarting..." | Out-File -Append $logFile

            try {
                Restart-Service -Name $serviceName -Force -ErrorAction Stop
                Write-Output "[$(Get-Date)] Successfully restarted '$serviceName'." | Out-File -Append $logFile
            } catch {
                Write-Output "[$(Get-Date)] FAILED to restart '$serviceName': $_" | Out-File -Append $logFile
            }

        } else {
            Write-Output "[$(Get-Date)] Service '$serviceName' is running normally." | Out-File -Append $logFile
        }
    }

    # Wait 5 minutes before checking again
    Start-Sleep -Seconds 300
}
