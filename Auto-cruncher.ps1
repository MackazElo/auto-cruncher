$YCruncher = "$PSScriptRoot\y-cruncher.exe"
$Test      = "100m"
$Runs      = 50
$Hostname = $env:COMPUTERNAME
$StartTest = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$LogFile   = ".\Results\$Runs-x-$Test-$Hostname-$StartTest.csv"

Add-Content $LogFile "Run,Start,End,Elapsed"
for ($i = 1; $i -le $Runs; $i++) {
    Write-Host "============================================================"
    Write-Host "Run $i / $Runs - $StartTime"
    $StartTime = Get-Date
    # Run y-cruncher and capture its output
    & $YCruncher skip-warnings bench $Test 

    $ExitCode = $LASTEXITCODE
    $EndTime = Get-Date

    $Elapsed = $EndTime - $StartTime
    Write-Host "Elapsed: $Elapsed"
    Add-Content $LogFile "$i,$StartTime,$EndTime,$Elapsed"
}

Write-Host "Completed $Runs runs."
Write-Host "Log: $LogFile"