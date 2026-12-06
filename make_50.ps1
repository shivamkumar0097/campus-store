$content = Get-Content README.md -Raw

for ($i = 1; $i -le 50; $i++) {
    if ($content -match "stationary") {
        $content = $content -replace "stationary", "stationery"
    } else {
        $content = $content -replace "stationery", "stationary"
    }

    Set-Content README.md -Value $content -NoNewline
    git add README.md
    git commit -m "update $i"
    Write-Host "Commit $i done"
}
