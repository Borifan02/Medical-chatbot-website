$ErrorActionPreference = "Stop"

# Always run from the project root
Set-Location -Path $PSScriptRoot

& "$PSScriptRoot\.venv\Scripts\python.exe" "$PSScriptRoot\app.py"
