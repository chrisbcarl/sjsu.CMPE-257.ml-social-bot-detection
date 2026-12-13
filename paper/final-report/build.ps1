$cwd = Get-Location
try {
    Set-Location $PSScriptRoot

    pdflatex final-report-257-carl_zepeda-silva -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd1-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}
    bibtex final-report-257-carl_zepeda-silva
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd2-bibtex!  rc=$LASTEXITCODE"; exit $LASTEXITCODE}
    pdflatex final-report-257-carl_zepeda-silva -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd3-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}
    pdflatex final-report-257-carl_zepeda-silva -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd4-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}

    Write-Host -ForegroundColor Green "$PSScriptRoot\final-report-257-carl_zepeda-silva.pdf"
    Write-Host -ForegroundColor Green "done!"
}
catch {
    Write-Error $_.Exception.Message
}
    finally {
    Set-Location $cwd
}
