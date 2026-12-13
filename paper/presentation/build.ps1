$cwd = Get-Location
try {
    Set-Location $PSScriptRoot

    pdflatex final-presentation -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd1-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}
    pdflatex final-presentation -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd2-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}

    Write-Host -ForegroundColor Green "$PSScriptRoot\final-presentation.pdf"
    Write-Host -ForegroundColor Green "done!"
}
catch {
    Write-Error $_.Exception.Message
}
    finally {
    Set-Location $cwd
}
