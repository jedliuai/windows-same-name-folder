param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$FilePath
)

Add-Type -AssemblyName System.Windows.Forms

try {
    $item = Get-Item -LiteralPath $FilePath -ErrorAction Stop

    if ($item.PSIsContainer) {
        [System.Windows.Forms.MessageBox]::Show(
            "Please select a file, not a folder.",
            "Create same-name empty folder",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Information
        ) | Out-Null
        exit 1
    }

    $parent = $item.DirectoryName
    $folderName = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
    $target = Join-Path -Path $parent -ChildPath $folderName

    if (Test-Path -LiteralPath $target) {
        [System.Windows.Forms.MessageBox]::Show(
            "Target folder already exists:`n$target",
            "Create same-name empty folder",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Warning
        ) | Out-Null
        exit 1
    }

    New-Item -ItemType Directory -Path $target -ErrorAction Stop | Out-Null
}
catch {
    [System.Windows.Forms.MessageBox]::Show(
        "Failed to create folder:`n$($_.Exception.Message)",
        "Create same-name empty folder",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    ) | Out-Null
    exit 1
}
