$scriptPath = Join-Path -Path $PSScriptRoot -ChildPath "Create-SameNameFolder.ps1"

if (-not (Test-Path -LiteralPath $scriptPath)) {
    throw "Script not found: $scriptPath"
}

$menuKey = "Software\Classes\*\shell\CreateSameNameFolder"
$commandKey = "Software\Classes\*\shell\CreateSameNameFolder\command"
$command = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "{0}" "%1"' -f $scriptPath

$menu = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($menuKey)
$menu.SetValue("MUIVerb", "Create same-name empty folder", [Microsoft.Win32.RegistryValueKind]::String)
$menu.SetValue("Icon", "shell32.dll,4", [Microsoft.Win32.RegistryValueKind]::String)
$menu.Close()

$commandSubKey = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($commandKey)
$commandSubKey.SetValue("", $command, [Microsoft.Win32.RegistryValueKind]::String)
$commandSubKey.Close()

Write-Host "Installed context menu: Create same-name empty folder"
Write-Host "You can now right-click any file to use it."
