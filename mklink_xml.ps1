param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('_en', '_zh')]
    [string]$Suffix
)

$ErrorActionPreference = 'Stop'

$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object -TypeName System.Security.Principal.WindowsPrincipal -ArgumentList $identity

if (-not $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $powershellExe = (Get-Process -Id $PID).Path
    $arguments = @(
        '-NoProfile',
        '-ExecutionPolicy', 'Bypass',
        '-File', "`"$PSCommandPath`"",
        '-Suffix', $Suffix
    )

    Start-Process -FilePath $powershellExe -Verb RunAs `
        -WorkingDirectory $PSScriptRoot `
        -ArgumentList $arguments
    exit
}

$sourceFiles = @(Get-ChildItem -LiteralPath $PSScriptRoot -Filter "*${Suffix}.xml" -File)

if ($sourceFiles.Count -eq 0) {
    throw "No files matching '*${Suffix}.xml' were found."
}

foreach ($sourceFile in $sourceFiles) {
    $targetName = $sourceFile.BaseName.Substring(
        0, $sourceFile.BaseName.Length - $Suffix.Length
    ) + '.xml'
    $linkPath = Join-Path -Path $PSScriptRoot -ChildPath $targetName
    $existingItem = Get-Item -LiteralPath $linkPath -Force -ErrorAction SilentlyContinue

    if ($null -ne $existingItem) {
        if ($existingItem.LinkType -ne 'SymbolicLink') {
            throw "Refusing to overwrite a non-symbolic-link target: $linkPath"
        }
        Remove-Item -LiteralPath $linkPath -Force
    }

    New-Item -ItemType SymbolicLink -Path $linkPath -Target $sourceFile.FullName |
        Out-Null
}