$Password = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force
$Users = @(
    @{First="Aina"; Last="Zaki"; Dept="HR"},
    @{First="Farid"; Last="Hakim"; Dept="Finance"},
    @{First="Daniel"; Last="Lim"; Dept="IT"}
)

foreach ($u in $Users) {
    $Username = ($u.First.Substring(0,1) + $u.Last).ToLower()
    $OU = "OU=$($u.Dept),DC=corp,DC=internal"
    New-ADUser -Name "$($u.First) $($u.Last)" `
               -GivenName $u.First `
               -Surname $u.Last `
               -SamAccountName $Username `
               -UserPrincipalName "$Username@corp.internal" `
               -Path $OU `
               -AccountPassword $Password `
               -Enabled $true
}
