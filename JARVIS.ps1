# Wizard starts.
Write-Host "Good evening, Sir. J.A.R.V.I.S. at your service. All systems are ready. Shall I begin the Probas SMB share migration?"
$answer = Read-Host "Yes or no"
if ($answer -ne "yes"){ exit }

$oldFolder_TEST_Bestand = Read-Host "Sir, please provide the TEST_Bestand path: "
$oldFolder_TEST_Shuttle = Read-Host "Sir, please provide the TEST_Shuttle path: "

# Creat an array for the old pathes.
$oldfolders = @($oldFolder_TEST_Bestand, $oldFolder_TEST_Shuttle)

Write-Host "Sir, the following source paths have been identified: "
Foreach ($folder in $oldfolders) {
    Write-Host " $folder"
}
Write-Host "Sir, please confirm the paths. Shall I proceed with storing the new share folder?"
$answer1 = Read-Host "Yes or no"
if ($answer1 -ne "yes") { exit }

Start-Sleep -Seconds 5

Write-Host "Sir, please provide the destination path for the new share folder: "
$proxy_BST_client = Read-Host "Sir, please provide the new TEST_BST_client path: "
$proxy_BST_ADMIN = Read-Host "Sir, please provide the new TEST_BST_CLIENT_ADMIN path: "
$proxy_SHUTTLE_client = Read-Host "Sir, please provide the new TEST_SHUTTLE_client path: "
$proxy_SHUTTLE_CLIENT_ADMIN = Read-Host "Sir, please provide the new TEST_SHUTTLE_CLIENT_ADMIN path: "

# Creat an array for the new sahres.
$newfolders = @($proxy_BST_client, $proxy_BST_ADMIN, $proxy_SHUTTLE_client, $proxy_SHUTTLE_CLIENT_ADMIN)

Write-Host "I will now verify the shares. Any that do not exist will be created accordingly."
# Check if share/folder exists. If not, creat one.
foreach ($folder in $newfolders) {
    if (-not (Test-Path $folder)) {
        New-Item $folder
    }
}
Write-Host "Sir, the following new elements have been created: "
Foreach ($folder in $newfolders) {
    Write-Host " $folder"
}

Write-Host "Sir, please confirm. Shall I proceed with retrieving the source path permissions?"
$answer2 = Read-Host "Yes or no"
if ($answer2 -ne "yes") { exit }

Write-Host "I will now retrieve the permissions from the source folders."

# Read permissions from old folders.
$ac1 = Get-Ac1 $oldfolders[0]
$ac2 = Get-Ac2 $oldfolders[1]

Write-Host "Source path permissions have been collected. Shall I proceed with applying them to the new share folders?"
$answer3 = Read-Host "Yes or no"
if ($answer3 -ne "yes") { exit }

# Apply access to new folders
Set-Ac1 $newfolders[0] $ac1
Set-Ac1 $newfolders[1] $ac1
Set-Ac2 $newfolders[2] $ac2
Set-Ac2 $newfolders[3] $ac2

Write-Host "Permissions have been applied to the share paths as follows: "
Foreach ($folder in $newfolders) {
    Write-Host " $folder"