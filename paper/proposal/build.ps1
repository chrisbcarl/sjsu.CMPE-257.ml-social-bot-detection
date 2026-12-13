$cwd = Get-Location
try {
    Set-Location $PSScriptRoot

    pdflatex project-proposal -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd1-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}
    pdflatex project-proposal -interaction=nonstopmode -halt-on-error
    if (0 -ne $LASTEXITCODE) {Write-Warning "failed cmd2-pdflatex! rc=$LASTEXITCODE"; exit $LASTEXITCODE}

    Write-Host -ForegroundColor Green "$PSScriptRoot\project-proposal.pdf"
    Write-Host -ForegroundColor Green "done!"
}
catch {
    Write-Error $_.Exception.Message
}
    finally {
    Set-Location $cwd
}
