#function GetStats {
#	$CPU = [math]::Round((Get-Counter -Counter "\processor(_total)\% processor time").CounterSamples.CookedValue,2)
#	$RAM = [math]::Round((Get-Counter -Counter "\memory\% committed bytes in use").CounterSamples.CookedValue,2)
#	return "CPU: $CPU % / RAM: $RAM %"
#} #debug

$users = quser | Select-String "Disc"
if ($users.Count -eq 0) { return "NULL" | ConvertTo-Json }

$usersToLogOff = @()
$usersLocked = @("username") #<< constraints defined here, to change
$processListLocked = @("1cv8", "ax32", "Nus", "wksprt") #<< constraints defined here, to change

$usersToLogOffObj = $users | ForEach-Object {

	$split = ($_.ToString() -split ' +')
	$username = $split[1]
	$id = $split[2]
	#Write-Host "$username" #debug
	#Write-Host $usersLocked -ForegroundColor Red #debug

	$processList = Get-Process | Where-Object SI -eq $id
	#Write-Host $processList.ProcessName #debug
	#Write-Host $processList.Count #debug
			
	$processList | ForEach-Object {
		if ($processListLocked -contains $_.ProcessName) {
			#Write-Host "$username [$id] contains $($_.ProcessName), locking..." -ForegroundColor Red #debug
			$usersLocked += $username
			#Write-Host $usersLocked #debug
		}
	}
		
	if (-not ($usersLocked -contains $username) ) {
		#Write-Host "$username [$id] can be logged off safely" -ForegroundColor Yellow #debug
		$usersToLogOff += $id
		
		[PSCustomObject]@{
			Username = [string]$username
			ID = [string]$id
		}
	}
		
}

#Write-Host "Stats before logging off: " $(GetStats) -ForegroundColor Cyan #debug
#Write-Host "Users [$usersLocked] locked" -ForegroundColor Red #debug
#Write-Host "Users [$usersToLogOff] can be logged off safely" -ForegroundColor Green #debug
if ( ($usersToLogOff.Count -eq 0) -and ($usersToLogOffObj.Count -eq 0) ) { return "NULL" | ConvertTo-Json }
$usersToLogOff | ForEach-Object { logoff $_ }
#Write-Host "Stats after logging off: " $(GetStats) -ForegroundColor Cyan #debug
return $usersToLogOffObj | ConvertTo-Json