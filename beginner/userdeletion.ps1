# -----------------------------------------
# PowerShell Script: Remove a Local User
# Author: Zaylon Freeman
# Description:
#   Checks if a local user exists,
#   deletes the user if found,
#   and prints the remaining local accounts.
# -----------------------------------------

$UserToRemove = "testuser"

# Check if user exists
if (Get-LocalUser -Name $UserToRemove -ErrorAction SilentlyContinue) {

    Write-Host "User '$UserToRemove' exists. Deleting user account..."
    
    # Delete the user
    net user $UserToRemove /delete | Out-Null

    Write-Host "User deleted successfully."

} else {

    Write-Host "User '$UserToRemove' does not exist."
}

# Show remaining local users
Write-Host "`n------ Current Local User Accounts ------"
Get-LocalUser

