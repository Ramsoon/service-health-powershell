# Script: MonitorAndRestartService.ps1
# Description: Checks if a specific Windows service is running. If it's stopped, the script restarts it and logs the action.

# Define the service name
$serviceName = "Spooler"   # Windows Print Spooler Service

# Define log file path
$logFile = "C:\Logs\ServiceMonitor.log"

# Check if the service exists
$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

if ($null -eq $service) {
    Write-Output "[$(Get-Date)] Service '$serviceName' not found." | Out-File -Append $logFile
    exit
}

# Check service status
if ($service.Status -ne 'Running') {
    Write-Output "[$(Get-Date)] Service '$serviceName' is not running. Attempting to restart..." | Out-File -Append $logFile

    try {
        Restart-Service -Name $serviceName -Force -ErrorAction Stop
        Write-Output "[$(Get-Date)] Successfully restarted '$serviceName'." | Out-File -Append $logFile
    } catch {
        Write-Output "[$(Get-Date)] Failed to restart '$serviceName': $_" | Out-File -Append $logFile
    }
} else {
    Write-Output "[$(Get-Date)] Service '$serviceName' is running normally." | Out-File -Append $logFile
}


