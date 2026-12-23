# Builds portfolio/assets/resume.pdf (English) and cv-tieng-viet.pdf from cv/*.html with headless Edge (or Chrome).
$goc = Split-Path -Parent $PSScriptRoot
$trinh = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
foreach ($cap in @(@('resume.html', 'resume.pdf'), @('cv-tieng-viet.html', 'cv-tieng-viet.pdf'))) {
  $html = Join-Path $PSScriptRoot $cap[0]
  $pdf = Join-Path $goc ('portfolio\assets\' + $cap[1])
  & $trinh --headless=new --disable-gpu --no-pdf-header-footer "--print-to-pdf=$pdf" ("file:///" + ($html -replace '\\', '/')) 2>$null | Out-Null
  Start-Sleep -Seconds 2
  Write-Output "PDF: $pdf"
}
