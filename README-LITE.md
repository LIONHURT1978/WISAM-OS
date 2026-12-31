# WISAM OS Lite

WISAM OS Lite is the practical, lightweight Linux-based edition of WISAM OS. It is developed separately from the original custom-kernel experiment.

## Design goals
- Debian stable (Trixie) base, amd64
- Lightweight XFCE desktop
- Arabic and English support
- NetworkManager for Wi-Fi and Ethernet
- Small network-oriented installer image, with a target of less than 500 MB
- Firefox ESR, LibreOffice and printing support installed after the first network connection

## Important size note
The ISO is intended to contain the lightweight desktop and network tools, not the full office suite or browser. Those applications are installed after setup from Debian repositories. The 500 MB ISO target is measured by CI; it is not claimed as achieved until a successful build reports the actual size.

## Build
The GitHub Actions workflow `.github/workflows/lite-build.yml` builds the Debian live image and uploads it as an artifact. It also checks the ISO size and records the build log.

## Install everyday applications
After booting the installed system and connecting to the internet, run:

```bash
sudo apt update
sudo apt install firefox-esr libreoffice-writer libreoffice-calc libreoffice-impress \
  cups system-config-printer printer-driver-gutenprint
```

Printer support depends on the printer model and available Linux driver/firmware. Some devices need an additional vendor driver.

## Scope
This is an early build configuration. Hardware compatibility, installer behavior, localization, and image size must be verified through CI and real-device testing.
