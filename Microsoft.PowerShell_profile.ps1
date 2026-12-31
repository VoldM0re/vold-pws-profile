# Requires Starship installed !!!
Invoke-Expression (&starship init powershell)

$env:EDITOR = "zed"
$env:VISUAL = "zed"

$ProgramsRoot = "E:\Programs"
$ProjectsRoot = "P:\Projects"

# --- Aliases --------------------------------------

Set-Alias c cls
Set-Alias touch New-Item

# --- Navigation -----------------------------------

function home { Set-Location $HOME }
function programs { Set-Location $ProgramsRoot }
function projects { Set-Location $ProjectsRoot }
function desktop { Set-Location ([Environment]::GetFolderPath("Desktop")) }

function ll { Get-ChildItem -Force @args }

# --- WinGet ---------------------------------------

function wi {
    param([Parameter(Mandatory)][string]$Package)
    winget install $Package --location "$ProgramsRoot\$Package" @args
}

function wu { winget upgrade @args }
function ws { winget search @args }
function wr { winget uninstall @args }
function wl { winget list @args }

# --- Utilities ------------------------------------

function which {
    param([string]$Name)
    Get-Command $Name | Select-Object Name, Source
}

function path { $env:PATH -split ";" }
function edit_profile { & $env:EDITOR $PROFILE }
