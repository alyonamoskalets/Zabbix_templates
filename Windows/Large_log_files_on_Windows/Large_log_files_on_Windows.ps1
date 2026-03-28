$WorkDir = "C:\Path\to\directory" #<< path to log files defined here, to change
$LogFiles = Get-ChildItem -Path $WorkDir -Filter "*.log" #<< log filenames defined here, to change
$MaxFileSize = 1181115006 #<< log file max size defined here (~1.10 GB), to change

if ($LogFiles.Count -eq 0) { return "NULL" | ConvertTo-Json }

$LargeLogFiles = ForEach ($LogFile in $LogFiles) {

	if ($LogFile.length -ge $MaxFileSize) {
		$FileNames = $LogFile.Name -join ", "
		$FileSizeFormatted = "{0:N2}" -f ($LogFile.length / 1073741824)
		$FileSizes = $FileSizeFormatted+" "+"GB" -join ", "
	}
	
	if ( ($FileNames.Count -eq 0) -and ($FileSizes.Count -eq 0) ) { return "NULL" | ConvertTo-Json }
	
	[PSCustomObject]@{
		Filename = [string]$FileNames
		Size = [string]$FileSizes
	}

}
return $LargeLogFiles | ConvertTo-Json