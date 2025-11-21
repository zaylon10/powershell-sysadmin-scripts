# ----Variables ----
$Name = "Zaylon"
$Role = "System Administrator (In Training)"
$FavoriteNumbers = 10..20 

# ---- (String Interpolation) ----
Write-Host "Name: $Name"
Write-Host "Role: $Role"

# ---- Beginner Basic Condition ----
if ($Name -eq "Zaylon") {
  Write-Host "Welcome back, $Name"
} else {
  Write-Host "Hello User."
}

#----Loop Example----
Write-Host "My favorite numbers are:"
foreach ($num in $FavoriteNumbers) {
  Write-Host " - $num"
}

