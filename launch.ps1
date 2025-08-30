$krita = "C:\Program Files (x86)\Steam\steamapps\common\Krita\krita\bin\krita.com"

while (1) {
    Remove-Item -Path "$env:APPDATA\krita\pykrita\plugin_updater.desktop"
    Remove-Item -Path "$env:APPDATA\krita\pykrita\plugin_updater" -Recurse
    Copy-Item -Path ".\plugin_updater.desktop" -Destination "$env:APPDATA\krita\pykrita"
    Copy-Item -Path ".\plugin_updater" -Destination "$env:APPDATA\krita\pykrita" -Recurse

    & $krita
}
