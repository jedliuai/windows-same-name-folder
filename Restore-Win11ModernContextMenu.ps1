$keyPath = "Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}"
$key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($keyPath)

if ($null -ne $key) {
    $key.Close()
    [Microsoft.Win32.Registry]::CurrentUser.DeleteSubKeyTree($keyPath)
}

Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 1
Start-Process explorer.exe

Write-Host "Windows 11 modern context menu restored for the current user."
