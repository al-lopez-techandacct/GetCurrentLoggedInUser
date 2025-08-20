$currentUser = (quser | Where-Object { $_ -match '>' }) -replace '\s{2,}', ',' | ConvertFrom-Csv -Header 'Username','SessionName','ID','State','IdleTime','LogonTime'
  $currentUsername = $currentUser.Username
  $currentUsername = $currentUsername.Replace(">","")

  $objUser = New-Object System.Security.Principal.NTAccount($currentUsername)
  $strSID = $objUser.Translate([System.Security.Principal.SecurityIdentifier])
  $CurrentLoggedInSID = $strSID.Value
  Write-Log -Message "Current logged in username = $currentUsername. Current logged in SID = $CurrentLoggedInSID." -LogFile $LogFileLocation -AddTimestamp
