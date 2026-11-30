$ErrorActionPreference = "Stop"
$source = Join-Path $PSScriptRoot "WarriorsCourt"
$target = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "Rainmeter\Skins\WarriorsCourt"

if (!(Test-Path $source)) {
    Write-Host "Could not find the WarriorsCourt skin folder beside this installer." -ForegroundColor Red
    Read-Host "Press Enter to close"
    exit 1
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $source "*") -Destination $target -Recurse -Force

$assets = Join-Path $target "@Resources"
New-Item -ItemType Directory -Force -Path $assets | Out-Null

$photos = @(
    @{ Name = "Curry.jpg"; Url = "https://upload.wikimedia.org/wikipedia/commons/4/40/Stephen_Curry_%2833140701266%29.jpg" },
    @{ Name = "Klay.jpg"; Url = "https://upload.wikimedia.org/wikipedia/commons/5/5c/Klay_Thompson_vs._Jared_Dudley_%28cropped%29.jpg" },
    @{ Name = "Draymond.jpg"; Url = "https://upload.wikimedia.org/wikipedia/commons/e/e8/Draymond_Green_against_Washington_%28cropped%29.jpg" }
)

foreach ($photo in $photos) {
    $destination = Join-Path $assets $photo.Name
    if (Test-Path $destination) {
        Write-Host "$($photo.Name) already exists - keeping your photo." -ForegroundColor DarkGray
        continue
    }

    try {
        Write-Host "Downloading $($photo.Name)..."
        Invoke-WebRequest -Uri $photo.Url -OutFile $destination -UseBasicParsing
    }
    catch {
        Write-Host "Could not download $($photo.Name). You can add it to $assets later." -ForegroundColor Yellow
    }
}

$rainmeter = Get-Process -Name Rainmeter -ErrorAction SilentlyContinue | Select-Object -First 1
if ($rainmeter) {
    Start-Process -FilePath $rainmeter.Path -ArgumentList "!RefreshApp"
}

Write-Host ""
Write-Host "WarriorsCourt has been updated. In Rainmeter, refresh and load the five skins again if needed." -ForegroundColor Green
Read-Host "Press Enter to close"
