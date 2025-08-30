Remove-Item -Path "$env:APPDATA\krita\pykrita\plugin_updater.desktop"
Remove-Item -Path "$env:APPDATA\krita\pykrita\plugin_updater" -Recurse
Copy-Item -Path ".\plugin_updater.desktop" -Destination "$env:APPDATA\krita\pykrita"
Copy-Item -Path ".\plugin_updater" -Destination "$env:APPDATA\krita\pykrita" -Recurse
