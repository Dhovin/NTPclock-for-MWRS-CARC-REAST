# NTP Dual Clock - CARC v4 (LOLIN S3 Mini)

- **Original author:** Bruce E. Hall, [w8bh.net](https://w8bh.net)
- **Current maintainers:** RAHinsley (VK2ARH), MJCulross (KD5RXT)
- **Hardware:** CARC v4 PCB, `LOLIN S3 Mini` board (ESP32-S3), and ILI9341 240x320 TFT display
- **License:** MIT License. See [LICENSE](LICENSE).

The clock shows UTC time and local time on a TFT display. It gets the time from NTP. It can also get the time from an optional GPS receiver.

The display shows these items:
- the time status
- the Wi-Fi signal strength
- the battery voltage
- solar weather data
- local weather data from a BME280 or BMP280 sensor
- internet weather data
- the Maidenhead grid square

## Other Documents

- **Operation and configuration manual:** [Software documentation/20261104 - NTPclock Software Documentation.pdf](Software%20documentation/20261104%20-%20NTPclock%20Software%20Documentation.pdf)
- **CARC kit build instructions:** [20261108 - NTPclock v4 for CARC Kit Build Instructions.pdf](20261108%20-%20NTPclock%20v4%20for%20CARC%20Kit%20Build%20Instructions.pdf)
- **Original W8BH document:** [W8BH NTP_DualClock.pdf](https://w8bh.net/NTP_DualClock.pdf). This document is for the older ESP32-WROOM-32 board. Do not use its pin numbers. Use the CARC v4 pin numbers in this file.
- **Revision history:** [README.txt](README.txt)

---

## What You Install and Where

**On your PC**, you install these items:
- Arduino IDE or `arduino-cli`
- the Espressif ESP32 board package
- 12 Arduino libraries

The PC compiles the source code. Then the PC sends the firmware to the `LOLIN S3 Mini` board through a USB cable.

**On the `LOLIN S3 Mini` board**, you flash the NTPclock firmware. The firmware comes from these files:
- [NTP_Dual_Clock_MWRS_V4_x.ino](NTP_Dual_Clock_MWRS_V4_x/NTP_Dual_Clock_MWRS_V4_x.ino)
- [tft_setup.h](NTP_Dual_Clock_MWRS_V4_x/tft_setup.h)
- [UserSettings.h](NTP_Dual_Clock_MWRS_V4_x/UserSettings.h)
- [Certificate.h](NTP_Dual_Clock_MWRS_V4_x/Certificate.h)

The `LOLIN S3 Mini` board does not need other software.

---

## Installation Procedure

### Step 1: Install the Software on Your PC

1. Download Arduino IDE from [https://www.arduino.cc/en/software](https://www.arduino.cc/en/software).
2. Install Arduino IDE. The tested versions are **2.3.10** and **1.8.19**.
3. Get a **USB-C data cable**.

> **WARNING:** Do not use a charge-only USB-C cable. The PC cannot find the `LOLIN S3 Mini` board with a charge-only cable.

The `LOLIN S3 Mini` board uses native USB. Windows 10, Windows 11, macOS and Linux find it without extra drivers.

---

### Step 2: Download This Repository

Do one of these two options.

- **Option A (ZIP file):**
  1. Go to [https://github.com/Dhovin/NTPclock-for-MWRS-CARC-REAST](https://github.com/Dhovin/NTPclock-for-MWRS-CARC-REAST).
  2. Click **Code > Download ZIP**.
  3. Extract the ZIP file.
- **Option B (Git):** Run this command:
  ```bash
  git clone https://github.com/Dhovin/NTPclock-for-MWRS-CARC-REAST.git
  ```

The Arduino sketch is in the folder [NTP_Dual_Clock_MWRS_V4_x/](NTP_Dual_Clock_MWRS_V4_x/). The file [tft_setup.h](NTP_Dual_Clock_MWRS_V4_x/tft_setup.h) is already set for **`CARC_V4_ESP32S3_MINI`**.

---

### Step 3: Install the Board Package, the Libraries and the Display Pin Settings

#### Option A: Use the Setup Script (Recommended)

The script does these tasks:
- It installs `arduino-cli`. On Windows, it uses `winget`.
- It adds the Espressif board URL.
- It installs `esp32:esp32@3.3.10`.
- It installs the 12 libraries.
- It sets the CARC v4 display pins in the `TFT_eSPI` file `User_Setup.h`.

Run the script from the repository root folder.

- **Windows (PowerShell):**
  ```powershell
  .\install_deps.ps1
  ```
- **macOS or Linux:** On macOS, first install `arduino-cli` with `brew install arduino-cli`. For other systems, see [Arduino CLI installation](https://arduino.github.io/arduino-cli/latest/installation/). Then run this command:
  ```bash
  chmod +x install_deps.sh && ./install_deps.sh
  ```

When the script is complete, go to **Step 4**.

#### Option B: Install by Hand in Arduino IDE

1. Install the ESP32 board package:
   1. Click **File > Preferences**. On macOS, click **Arduino IDE > Settings**.
   2. Find **Additional Boards Manager URLs**.
   3. Add this URL:
      ```text
      https://espressif.github.io/arduino-esp32/package_esp32_index.json
      ```
   4. Click **Tools > Board > Boards Manager...**.
   5. Search for **`esp32`**.
   6. Install **`esp32` by Espressif Systems**. The tested version is **`3.3.10`**.

   For more data, see the [Espressif installation documentation](https://docs.espressif.com/projects/arduino-esp32/en/latest/installing.html).

2. Install the 12 libraries. Click **Sketch > Include Library > Manage Libraries...**.

   | Library | Author | Tested version | Link or note |
   | --- | --- | --- | --- |
   | **TFT_eSPI** | Bodmer | `2.5.43` | [GitHub](https://github.com/Bodmer/TFT_eSPI) |
   | **ezTime** | Rop Gonggrijp | `0.8.3` | [GitHub](https://github.com/ropg/ezTime) |
   | **ArduinoJson** | Benoit Blanchon | `7.4.3` | [arduinojson.org](https://arduinojson.org/) |
   | **Button2** | Lennart Hennigs | `2.7.0` | [GitHub](https://github.com/LennartHennigs/Button2) |
   | **ESP Async WebServer** | ESP32Async | `3.12.1` | [GitHub](https://github.com/ESP32Async/ESPAsyncWebServer) |
   | **Async TCP** | ESP32Async | `3.5.0` | [GitHub](https://github.com/ESP32Async/AsyncTCP) |
   | **TinyGPSPlus** | Mikal Hart | `1.0.3` | [GitHub](https://github.com/mikalhart/TinyGPSPlus) |
   | **SparkFun u-blox GNSS Arduino Library** | SparkFun Electronics | `2.2.29` | [GitHub](https://github.com/sparkfun/SparkFun_u-blox_GNSS_Arduino_Library) |
   | **EspSoftwareSerial** | Dirk Kaar | `8.1.0` | [GitHub](https://github.com/plerup/espsoftwareserial) |
   | **Preferences** | Volodymyr Shymanskyy | `2.4.0` | Install from the Library Manager |
   | **Adafruit BME280 Library** | Adafruit | `2.3.0` | [GitHub](https://github.com/adafruit/Adafruit_BME280_Library). Click **Install all**. |
   | **Adafruit BMP280 Library** | Adafruit | `3.0.0` | [GitHub](https://github.com/adafruit/Adafruit_BMP280_Library). Click **Install all**. |

3. Set the display pins in the `TFT_eSPI` file `User_Setup.h`.

   The `User_Setup.h` file is in the `TFT_eSPI` library folder. The default path is `Documents/Arduino/libraries/TFT_eSPI/User_Setup.h`. To find your path, click **File > Preferences** and read **Sketchbook location**.

   Do one of these two options.

   - **Option 1 (faster):** Copy the file [TFT_eSPI_User_Setup.h](TFT_eSPI_User_Setup.h) from this repository. Put the copy in the `TFT_eSPI` library folder. Replace the file `User_Setup.h`.
   - **Option 2:** Edit the file `User_Setup.h` by hand.
     1. Make sure these lines are not commented out: `#define ILI9341_DRIVER`, `#define USE_HSPI_PORT`, `LOAD_GLCD`, `LOAD_FONT2`, `LOAD_FONT4`, `LOAD_FONT6`, `LOAD_FONT7`, `LOAD_FONT8` and `LOAD_GFXFF`.
     2. Delete the default `TFT_MISO`, `TFT_MOSI`, `TFT_SCLK`, `TFT_CS`, `TFT_DC` and `TFT_RST` lines.
     3. Add these CARC v4 lines:
        ```cpp
        #define TFT_MOSI  11
        #define TFT_MISO  12
        #define TFT_SCLK  13
        #define TFT_RST    5
        #define TFT_CS     6
        #define TFT_DC     7
        #define TFT_RGB_ORDER TFT_BRG
        ```

---

### Step 4: Change the Default Settings (Optional)

You can change the defaults before you compile. Edit the file [UserSettings.h](NTP_Dual_Clock_MWRS_V4_x/UserSettings.h).

These are the main settings:
- `DEFAULT_TITLE`: the banner text. The maximum length is 8 characters. Use your call sign, for example.
- `timeZones[]`: the list of time zones.
- `DEFAULT_AP_NAME`: the Wi-Fi name of the clock. The default is `"NTPCLOCK_AP"`.

You can also change most settings later on the web pages of the clock.

---

### Step 5: Build and Flash the Firmware

Do one of these two options. Option A uses the file [sketch.yaml](NTP_Dual_Clock_MWRS_V4_x/sketch.yaml). This file sets the board and the partition scheme for you.

#### Option A: Use `arduino-cli`

1. Connect the `LOLIN S3 Mini` board to your PC with the USB-C data cable.
2. Do the next three steps **only for the first flash**. They put the board in bootloader mode.
   1. Push and hold the **`0`** (or **`BOOT`**) button on the `LOLIN S3 Mini` board.
   2. Push and release the **`RST`** (or **`RESET`**) button.
   3. Release the **`0`** (or **`BOOT`**) button.
3. Find the serial port. Run this command:
   ```powershell
   arduino-cli board list
   ```
   On Windows, the port name is similar to `COM8`. On Linux and macOS, it is similar to `/dev/ttyACM0`.
4. Build the firmware. Run this command from the repository root folder:
   ```powershell
   arduino-cli compile NTP_Dual_Clock_MWRS_V4_x
   ```
5. Flash the firmware. Run this command. Use your port name instead of `COM8`:
   ```powershell
   arduino-cli upload -p COM8 NTP_Dual_Clock_MWRS_V4_x
   ```
6. Push the **`RST`** button one time to start the firmware.

To build and flash with one command, use this command:
```powershell
arduino-cli compile -u -p COM8 NTP_Dual_Clock_MWRS_V4_x
```

You do not need bootloader mode for the next flashes.

#### Option B: Use Arduino IDE

1. Open the file [NTP_Dual_Clock_MWRS_V4_x.ino](NTP_Dual_Clock_MWRS_V4_x/NTP_Dual_Clock_MWRS_V4_x.ino) in Arduino IDE.
2. In the **Tools** menu, set these values:
   - **Board:** `LOLIN S3 Mini` (in **Tools > Board > esp32**)
   - **Upload Speed:** `921600`
   - **USB Mode:** `Hardware CDC and JTAG`
   - **USB CDC On Boot:** `Enabled`
   - **USB Firmware MSC On Boot:** `Disabled`
   - **USB DFU On Boot:** `Disabled`
   - **Upload Mode:** `UART0 / Hardware CDC`
   - **CPU Frequency:** `240MHz (WiFi)`
   - **Flash Mode:** `QIO 80MHz`
   - **Partition Scheme:** `Huge App (3MB No OTA/1MB SPIFFS)`
   - **Core Debug Level:** `None`
   - **Arduino Runs On:** `Core 1`
   - **Events Run On:** `Core 1`
   - **Erase All Flash Before Sketch Upload:** `Disabled`
3. Connect the `LOLIN S3 Mini` board to your PC with the USB-C data cable.
4. Do the next three steps **only for the first flash**.
   1. Push and hold the **`0`** (or **`BOOT`**) button.
   2. Push and release the **`RST`** (or **`RESET`**) button.
   3. Release the **`0`** (or **`BOOT`**) button.
5. Click **Tools > Port**. Select the port of the board.
6. Click **Upload**.
7. Push the **`RST`** button one time to start the firmware.

> **NOTE:** If the build stops with the message "text section exceeds available space in board", the **Partition Scheme** is not correct. Set it to `Huge App (3MB No OTA/1MB SPIFFS)`.

---

### Step 6: Do the First Start of the Clock

1. Apply power to the clock. The clock starts a Wi-Fi access point. The default name is **`NTPCLOCK_AP`**.
2. Connect your phone or PC to **`NTPCLOCK_AP`**.
3. Open **`http://10.1.1.1`** in a web browser.
4. Click the **NETWORK** tab.
5. Enter the name and password of 1 to 6 Wi-Fi networks.
6. Click **Save/Apply**.
7. Click the **CONFIG** tab.
8. Set the banner title, the time zones, the GPS mode and the display options.
9. For internet weather, enter your OpenWeatherMap API key. To get a free key, go to [https://home.openweathermap.org/users/sign_up](https://home.openweathermap.org/users/sign_up).
10. Click **Save/Apply**.

---

## Troubleshooting

| Symptom | Cause | Action |
| --- | --- | --- |
| The display is white and the backlight is on. | The display pin settings in `User_Setup.h` are not correct, or the firmware is old. | Do Step 3 again. Build and flash the firmware again. |
| The upload shows `No changed sectors found`. | Arduino IDE used old build files. | Close Arduino IDE. Open it again. Click **Upload**. |
| The build stops with `text section exceeds available space in board`. | The partition scheme is too small. | Set **Partition Scheme** to `Huge App (3MB No OTA/1MB SPIFFS)`. |
| The serial monitor shows `BME280 sensor NOT found`. | No BME280 or BMP280 sensor is in the clock. | No action is necessary. The clock operates without the sensor. |

---

## Terms

| Term | Meaning |
| --- | --- |
| Flash | Write the firmware to the `LOLIN S3 Mini` board. |
| Firmware | The program that operates on the `LOLIN S3 Mini` board. |
| Bootloader mode | A mode of the `LOLIN S3 Mini` board that accepts new firmware. |
| Partition scheme | The way the flash memory has sections for the program and for data. |
| Display | The ILI9341 TFT screen. |
| Clock | The complete NTP clock. It has the CARC v4 PCB, the `LOLIN S3 Mini` board and the display. |
