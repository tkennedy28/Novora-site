# Novora local server - run this script from the "novora website" folder
$port = 5500
$root = $PSScriptRoot

# Try Python first (built into many setups)
$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) { $python = Get-Command python3 -ErrorAction SilentlyContinue }

if ($python) {
  Write-Host "Starting Python server at http://localhost:$port"
  Write-Host "Press Ctrl+C to stop."
  Write-Host ""
  Set-Location $root
  & $python.Source -m http.server $port
  exit
}

# Fallback: Node serve
Write-Host "Starting serve at http://localhost:$port"
Write-Host "Press Ctrl+C to stop."
Write-Host ""
Set-Location $root
npx --yes serve $root -l $port
