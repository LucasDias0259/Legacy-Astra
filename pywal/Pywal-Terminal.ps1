# Pywal terminal selector - PowerShell 5.1+
$ErrorActionPreference = "Stop"
$folder = Join-Path $env:USERPROFILE "OneDrive\Imagens\custom wallpapers"
$extensions = @(".jpg", ".jpeg", ".png", ".webp", ".bmp")
$images = @(Get-ChildItem -LiteralPath $folder -File |
    Where-Object { $extensions -contains $_.Extension.ToLowerInvariant() } |
    Sort-Object Name)

if (-not $images) {
    Write-Host "Nenhum wallpaper encontrado em: $folder" -ForegroundColor Yellow
    exit 1
}

$selected = 0
$firstVisible = 0
$pageSize = 15

function Show-WallpaperMenu {
    Clear-Host
    Write-Host "  PYwal | SELECIONE UM WALLPAPER" -ForegroundColor Cyan
    Write-Host "  Use ↑/↓ para navegar  •  Enter para aplicar  •  Esc para sair" -ForegroundColor DarkGray
    Write-Host ""
    $script:firstVisible = [Math]::Max(0, [Math]::Min($script:selected - $script:pageSize + 1, $script:images.Count - $script:pageSize))
    $script:firstVisible = [Math]::Max(0, $script:firstVisible)
    $last = [Math]::Min($script:images.Count - 1, $script:firstVisible + $script:pageSize - 1)
    for ($i = $script:firstVisible; $i -le $last; $i++) {
        $name = $script:images[$i].Name
        if ($i -eq $script:selected) {
            Write-Host ("  > {0,2}. {1}" -f ($i + 1), $name) -ForegroundColor Black -BackgroundColor Cyan
        } else {
            Write-Host ("    {0,2}. {1}" -f ($i + 1), $name) -ForegroundColor Gray
        }
    }
    Write-Host ""
    Write-Host ("  {0} imagens | {1}/{2}" -f $script:images.Count, ($script:selected + 1), $script:images.Count) -ForegroundColor DarkGray
}

while ($true) {
    Show-WallpaperMenu
    $key = [Console]::ReadKey($true)
    switch ($key.Key) {
        "UpArrow"   { if ($selected -gt 0) { $selected-- } }
        "DownArrow" { if ($selected -lt ($images.Count - 1)) { $selected++ } }
        "Home"      { $selected = 0 }
        "End"       { $selected = $images.Count - 1 }
        "Enter"     { break }
        "Escape"    { Write-Host "`nCancelado." -ForegroundColor DarkGray; exit 0 }
    }
    if ($key.Key -eq "Enter") { break }
}

$wallpaper = $images[$selected]
Write-Host "`nAplicando: $($wallpaper.Name)" -ForegroundColor Cyan
& wal -i $wallpaper.FullName -n
if ($LASTEXITCODE -ne 0) {
    Write-Host "Erro ao executar Pywal16." -ForegroundColor Red
    exit $LASTEXITCODE
}

if (-not ("WallpaperSetter" -as [type])) {
    Add-Type @"
using System.Runtime.InteropServices;
public class WallpaperSetter {
    [DllImport("user32.dll", CharSet=CharSet.Auto)]
    public static extern int SystemParametersInfo(int action, int param, string path, int flags);
}
"@
}
$result = [WallpaperSetter]::SystemParametersInfo(20, 0, $wallpaper.FullName, 3)
if ($result -eq 0) {
    Write-Host "Pywal gerou as cores, mas o Windows não confirmou a troca do wallpaper." -ForegroundColor Yellow
} else {
    Write-Host "Wallpaper alterado: $($wallpaper.Name)" -ForegroundColor Green
}
