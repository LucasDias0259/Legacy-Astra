$wallpaper = "$env:USERPROFILE\OneDrive\Imagens\custom wallpapers\ign_unsplash41.png"

wal -i $wallpaper -n

if ($LASTEXITCODE -eq 0) {
    Write-Host "Paleta Pywal atualizada com sucesso!"
}