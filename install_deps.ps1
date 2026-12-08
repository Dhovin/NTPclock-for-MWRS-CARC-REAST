# This script installs the software for the NTP Dual Clock (CARC v4, LOLIN S3 Mini board).
# It installs the board package, the libraries and the display pin settings.
# It needs Arduino CLI: https://arduino.github.io/arduino-cli/latest/installation/

$ErrorActionPreference = "Stop"

if (-not (Get-Command arduino-cli -ErrorAction SilentlyContinue)) {
    Write-Host "arduino-cli is not installed. Installing it with winget..." -ForegroundColor Yellow
    winget install ArduinoSA.CLI
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")
    if (-not (Get-Command arduino-cli -ErrorAction SilentlyContinue)) {
        Write-Host "Close this terminal. Open a new terminal. Run this script again." -ForegroundColor Cyan
        exit 0
    }
}

Write-Host "Setting up Arduino CLI..." -ForegroundColor Cyan
if (-not (Test-Path "$env:LOCALAPPDATA\Arduino15\arduino-cli.yaml")) {
    arduino-cli config init
}
arduino-cli config set board_manager.additional_urls "https://espressif.github.io/arduino-esp32/package_esp32_index.json"
arduino-cli core update-index

Write-Host "Installing the ESP32 board package 3.3.10..." -ForegroundColor Cyan
arduino-cli core install esp32:esp32@3.3.10

$libraries = @(
    "TFT_eSPI@2.5.43",
    "ezTime@0.8.3",
    "ArduinoJson@7.4.3",
    "Button2@2.7.0",
    "ESP Async WebServer@3.12.1",
    "Async TCP@3.5.0",
    "TinyGPSPlus@1.0.3",
    "SparkFun u-blox GNSS Arduino Library@2.2.29",
    "EspSoftwareSerial@8.1.0",
    "Preferences@2.4.0",
    "Adafruit BME280 Library@2.3.0",
    "Adafruit BMP280 Library@3.0.0"
)

foreach ($lib in $libraries) {
    Write-Host "Installing the library: $lib" -ForegroundColor Cyan
    arduino-cli lib install "$lib"
}

# Set the CARC_V4_ESP32S3_MINI display pins in the TFT_eSPI file User_Setup.h
$userDir = (arduino-cli config get directories.user 2>$null)
if (-not $userDir) { $userDir = Join-Path $env:USERPROFILE "Documents\Arduino" }
$userSetup = Join-Path $userDir "libraries\TFT_eSPI\User_Setup.h"

if (Test-Path $userSetup) {
    Write-Host "Setting the CARC v4 display pins in User_Setup.h..." -ForegroundColor Cyan
    $content = Get-Content $userSetup -Raw
    if ($content -notmatch "CARC_V4_ESP32S3_MINI") {
        $carcPins = @"
// CARC_V4_ESP32S3_MINI display pins (matching NTP_Dual_Clock_MWRS_V4_x/tft_setup.h)
#define TFT_MOSI  11
#define TFT_MISO  12
#define TFT_SCLK  13
#define TFT_RST    5
#define TFT_CS     6
#define TFT_DC     7
#define TFT_RGB_ORDER TFT_BRG
"@
        $content = $content -replace "(?s)// For NodeMCU - use pin numbers.*?#define TFT_RST\s+PIN_D4[^\r\n]*", $carcPins
        $content = $content -replace "//#define USE_HSPI_PORT", "#define USE_HSPI_PORT"
        Set-Content -Path $userSetup -Value $content -NoNewline
        Write-Host "Changed the file $userSetup" -ForegroundColor Green
    } else {
        Write-Host "User_Setup.h already has the CARC v4 display pins." -ForegroundColor Green
    }
} else {
    Write-Warning "The file $userSetup is not found. Set the display pins by hand. See README.md."
}

Write-Host "`nSetup is complete. Open NTP_Dual_Clock_MWRS_V4_x/NTP_Dual_Clock_MWRS_V4_x.ino in Arduino IDE." -ForegroundColor Green
