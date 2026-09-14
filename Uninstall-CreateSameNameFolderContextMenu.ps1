$menuKey = "Software\Classes\*\shell\CreateSameNameFolder"

$key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($menuKey)
if ($null -ne $key) {
    $key.Close()
    [Microsoft.Win32.Registry]::CurrentUser.DeleteSubKeyTree($menuKey)
    Write-Host "Uninstalled context menu: Create same-name empty folder"
}
else {
    Write-Host "Context menu was not found."
}
