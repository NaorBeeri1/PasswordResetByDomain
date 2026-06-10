# Clear screen and prompt for input
cls
$inputValue = Read-Host "Enter the username OR email address of the user"

# Domain-specific passwords
$passwordMap = @{
    "harzfeld.clalit.org.il"   = "QWer2025!@"
    "schneider.clalit.org.il"  = "QWer2025!@"
    "beilinson.clalit.org.il"  = "Aa12345678!"
}
$defaultPassword = "Aa123456"

$forest = (Get-ADForest).Domains
$result = ""

# Try to find and reset the user in each domain
foreach ($domain in $forest) {
    try {
        # Determine if input is email or username
        if ($inputValue -like "*@*") {
            $user = Get-ADUser -Filter { mail -eq $inputValue } -Server $domain -Properties SamAccountName, LockedOut
        } else {
            $user = Get-ADUser -Filter { SamAccountName -eq $inputValue } -Server $domain -Properties SamAccountName, LockedOut
        }

        if ($user) {
            # Pick the correct password for the domain
            $passwordString = if ($passwordMap.ContainsKey($domain)) { $passwordMap[$domain] } else { $defaultPassword }
            $password = ConvertTo-SecureString $passwordString -AsPlainText -Force

            # Reset password and force change on next logon
            Set-ADAccountPassword -Identity $user -NewPassword $password -Reset -Server $domain
            Set-ADUser -Identity $user -ChangePasswordAtLogon $true -Server $domain

            # Unlock account if locked
            if ($user.LockedOut) {
                Unlock-ADAccount -Identity $user -Server $domain
            }

            $result = @"
SUCCESS: Password for '$($user.SamAccountName)' was reset.
Domain: $domain
Password used: $passwordString
User must change password at next login.
Account was unlocked if it was locked.
"@
            break
        }
    } catch {
        $result = "FAILED: Error while processing user '$inputValue'.`nReason: $($_.Exception.Message)"
    }
}

if (-not $result) {
    $result = "FAILED: User '$inputValue' not found in any domain."
}

# Output result to notepad
$outputFile = "C:\Users\Public\Downloads\Password_Reset_Result.txt"
$result | Out-File $outputFile
Start-Process -FilePath $outputFile 
