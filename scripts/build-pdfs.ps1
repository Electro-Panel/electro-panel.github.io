$ErrorActionPreference = "Stop"

$siteRoot = Split-Path -Parent $PSScriptRoot
$docsDir = Join-Path $siteRoot "docs"

$browserCandidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)

$browser = $browserCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $browser) {
  throw "Could not find Chrome or Edge executable for headless PDF generation."
}

Write-Host "Using browser: $browser"

$jobs = @(
  @{
    Input  = Join-Path $docsDir "index.html"
    Output = Join-Path $docsDir "Electro-Manual-v1.0-UK.pdf"
  },
  @{
    Input  = Join-Path $docsDir "en.html"
    Output = Join-Path $docsDir "Electro-Manual-v1.0-EN.pdf"
  }
)

foreach ($job in $jobs) {
  $fileUri = [System.Uri]::new($job.Input).AbsoluteUri
  Write-Host "Rendering $($job.Output) ..."
  $proc = Start-Process -FilePath $browser -ArgumentList @(
    "--headless=new",
    "--disable-gpu",
    "--no-pdf-header-footer",
    "--print-to-pdf=$($job.Output)",
    $fileUri
  ) -Wait -PassThru -NoNewWindow

  if ($proc.ExitCode -ne 0 -or -not (Test-Path $job.Output)) {
    throw "Failed to render PDF: $($job.Output) (exit $($proc.ExitCode))"
  }

  $sizeKb = [math]::Round((Get-Item $job.Output).Length / 1KB, 1)
  Write-Host "  OK -> $sizeKb KB"
}
