$keyPath = "Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32"
$key = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($keyPath)
$key.SetValue("", "", [Microsoft.Win32.RegistryValueKind]::String)
$key.Close()

Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 1
Start-Process explorer.exe

Write-Host "Windows 11 classic context menu enabled for the current user."
