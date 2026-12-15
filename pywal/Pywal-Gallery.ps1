# Pywal16 Wallpaper Gallery for Windows
# Opens a dark thumbnail gallery and applies the selected wallpaper.

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

if (-not ("WallpaperSetter" -as [type])) {
    Add-Type @"
using System.Runtime.InteropServices;
public class WallpaperSetter {
    [DllImport("user32.dll", SetLastError=true, CharSet=CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
"@
}

$wallpaperFolder = Join-Path $env:USERPROFILE "OneDrive\Imagens\custom wallpapers"

if (-not (Test-Path -LiteralPath $wallpaperFolder)) {
    [System.Windows.Forms.MessageBox]::Show(
        "A pasta de wallpapers não foi encontrada:`n$wallpaperFolder",
        "Pywal Gallery",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    ) | Out-Null
    return
}

$extensions = @(".jpg", ".jpeg", ".png", ".bmp", ".gif", ".tif", ".tiff")
$wallpapers = Get-ChildItem -LiteralPath $wallpaperFolder -File |
    Where-Object { $extensions -contains $_.Extension.ToLowerInvariant() } |
    Sort-Object Name

if (-not $wallpapers) {
    [System.Windows.Forms.MessageBox]::Show("Nenhuma imagem compatível foi encontrada na pasta.", "Pywal Gallery") | Out-Null
    return
}

$form = New-Object System.Windows.Forms.Form
$form.Text = "Wallpapers"
$form.StartPosition = "CenterScreen"
$form.Size = New-Object System.Drawing.Size(1120, 760)
$form.MinimumSize = New-Object System.Drawing.Size(720, 480)
$form.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 27)
$form.ForeColor = [System.Drawing.Color]::White
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$form.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::Dpi

$header = New-Object System.Windows.Forms.Panel
$header.Dock = "Top"
$header.Height = 54
$header.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 27)

$title = New-Object System.Windows.Forms.Label
$title.Text = "SELECIONE UM WALLPAPER"
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(18, 17)
$title.Font = New-Object System.Drawing.Font("Segoe UI Semibold", 11)
$title.ForeColor = [System.Drawing.Color]::FromArgb(230, 232, 238)
$header.Controls.Add($title)

$count = New-Object System.Windows.Forms.Label
$count.Text = "$($wallpapers.Count) imagens"
$count.AutoSize = $true
$count.Anchor = "Top,Right"
$count.Location = New-Object System.Drawing.Point(1010, 19)
$count.ForeColor = [System.Drawing.Color]::FromArgb(145, 150, 160)
$header.Controls.Add($count)

$gallery = New-Object System.Windows.Forms.FlowLayoutPanel
$gallery.Dock = "Fill"
$gallery.AutoScroll = $true
$gallery.WrapContents = $true
$gallery.Padding = New-Object System.Windows.Forms.Padding(14, 12, 14, 14)
$gallery.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 27)

$form.Controls.Add($gallery)
$form.Controls.Add($header)

$script:thumbnailImages = New-Object System.Collections.Generic.List[System.Drawing.Image]

foreach ($wallpaper in $wallpapers) {
    try {
        $sourceImage = [System.Drawing.Image]::FromFile($wallpaper.FullName)
        $thumbnail = $sourceImage.GetThumbnailImage(190, 112, $null, [IntPtr]::Zero)
        $sourceImage.Dispose()
        $script:thumbnailImages.Add($thumbnail)

        $tile = New-Object System.Windows.Forms.Button
        $tile.Width = 196
        $tile.Height = 145
        $tile.Margin = New-Object System.Windows.Forms.Padding(7)
        $tile.FlatStyle = "Flat"
        $tile.FlatAppearance.BorderSize = 1
        $tile.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(55, 60, 70)
        $tile.BackColor = [System.Drawing.Color]::FromArgb(29, 32, 39)
        $tile.ForeColor = [System.Drawing.Color]::FromArgb(225, 228, 235)
        $tile.Font = New-Object System.Drawing.Font("Segoe UI", 8.5)
        $tile.Text = $wallpaper.BaseName
        $tile.TextAlign = "BottomCenter"
        $tile.Image = $thumbnail
        $tile.ImageAlign = "TopCenter"
        $tile.TextImageRelation = "ImageAboveText"
        $tile.Tag = $wallpaper.FullName
        $tile.Cursor = [System.Windows.Forms.Cursors]::Hand

        $tile.Add_MouseEnter({
            $this.BackColor = [System.Drawing.Color]::FromArgb(43, 48, 58)
        })
        $tile.Add_MouseLeave({
            $this.BackColor = [System.Drawing.Color]::FromArgb(29, 32, 39)
        })

        $tile.Add_Click({
            $selectedPath = [string]$this.Tag
            $this.FindForm().Enabled = $false
            try {
                & wal -i $selectedPath -n
                if ($LASTEXITCODE -ne 0) {
                    throw "O Pywal16 retornou um erro (código $LASTEXITCODE)."
                }

                $result = [WallpaperSetter]::SystemParametersInfo(20, 0, $selectedPath, 3)
                if ($result -eq 0) {
                    throw "O Windows não conseguiu aplicar o papel de parede."
                }

                $this.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK
                $this.FindForm().Close()
            }
            catch {
                $this.FindForm().Enabled = $true
                [System.Windows.Forms.MessageBox]::Show(
                    $_.Exception.Message,
                    "Erro ao aplicar wallpaper",
                    [System.Windows.Forms.MessageBoxButtons]::OK,
                    [System.Windows.Forms.MessageBoxIcon]::Error
                ) | Out-Null
            }
        }.GetNewClosure())

        $gallery.Controls.Add($tile)
    }
    catch {
        Write-Warning "Não foi possível carregar '$($wallpaper.Name)': $($_.Exception.Message)"
    }
}

[void]$form.ShowDialog()

foreach ($thumbnail in $script:thumbnailImages) {
    $thumbnail.Dispose()
}
$form.Dispose()

