
# Crimson SDDM

<p align="center">
  <img src="https://img.shields.io/badge/Linux-Supported-FCCB78?style=for-the-badge&logo=linux&logoColor=FCCB78" alt="Linux">
  <img src="https://img.shields.io/badge/SDDM-Theme-CC3545?style=for-the-badge" alt="SDDM">
  <img src="https://img.shields.io/badge/Qt-5-41CD52?style=for-the-badge&logo=qt&logoColor=white" alt="Qt 5">
  <img src="https://img.shields.io/badge/QML-Interface-8A6CCF?style=for-the-badge" alt="QML">
</p>

<p align="center">
  A celestial-inspired SDDM login theme featuring an animated space background, elegant golden accents, and a minimal dark interface.
</p>

<p align="center">
  <img src="screenshots/preview-1.png" width="100%" alt="Crimson SDDM Preview">
</p>

---

<p>
  <img src="https://api.iconify.design/tabler/sparkles.svg?color=%23FCCB78" width="22" height="22" alt="Features" align="absmiddle">
  <strong> Features</strong>
</p>

- Animated space video background
- Celestial-inspired visual design
- Elegant golden accents
- Minimal dark interface
- SDDM authentication integration
- Username and password authentication
- Shutdown and restart controls
- Muted background video

---

<p>
  <img src="https://api.iconify.design/tabler/package.svg?color=%23FCCB78" width="22" height="22" alt="Requirements" align="absmiddle">
  <strong> Requirements</strong>
</p>

<p>
  <img src="https://img.shields.io/badge/SDDM-Required-CC3545?style=flat-square" alt="SDDM">
  <img src="https://img.shields.io/badge/Qt-5-41CD52?style=flat-square&logo=qt" alt="Qt 5">
  <img src="https://img.shields.io/badge/Qt%20Quick-2.15-41CD52?style=flat-square" alt="Qt Quick">
  <img src="https://img.shields.io/badge/Qt%20Multimedia-5.15-41CD52?style=flat-square" alt="Qt Multimedia">
</p>

- SDDM
- Qt 5
- Qt Quick 2.15
- Qt Multimedia 5.15
- SddmComponents 2.0

---

<p>
  <img src="https://api.iconify.design/tabler/download.svg?color=%23FCCB78" width="22" height="22" alt="Installation" align="absmiddle">
  <strong> Installation</strong>
</p>

**1. Clone the repository**

```bash
git clone https://github.com/The3ePe1r/Crimson-SDDM.git
cd Crimson-SDDM
```

**2. Install the theme**

```bash
sudo mkdir -p /usr/share/sddm/themes/Crimson
sudo cp -r Assets Main.qml metadata.desktop theme.conf /usr/share/sddm/themes/Crimson/
```

**3. Configure SDDM**

Create `/etc/sddm.conf.d/theme.conf`:

```ini
[Theme]
Current=Crimson
```

**4. Apply the theme**

```bash
sudo systemctl restart sddm
```

> **Warning:** Restarting SDDM terminates your current graphical session. Save your work first.

---

<p>
  <img src="https://api.iconify.design/tabler/player-play.svg?color=%23FCCB78" width="22" height="22" alt="Preview Mode" align="absmiddle">
  <strong> Preview Mode</strong>
</p>

Test the theme without restarting SDDM:

```bash
sddm-greeter --test-mode --theme .
```

---

<p>
  <img src="https://api.iconify.design/tabler/settings.svg?color=%23FCCB78" width="22" height="22" alt="Customization" align="absmiddle">
  <strong> Customization</strong>
</p>

| File / Directory | Description |
|---|---|
| `Main.qml` | Interface, typography, colors and layout |
| `Assets/Backgrounds/` | Animated background video |
| `theme.conf` | Theme configuration |
| `metadata.desktop` | Theme metadata |

---

<p>
  <img src="https://api.iconify.design/tabler/folder.svg?color=%23FCCB78" width="22" height="22" alt="Project Structure" align="absmiddle">
  <strong> Project Structure</strong>
</p>

```text
Crimson-SDDM/
├── Assets/
│   └── Backgrounds/
│       └── space-background.mp4
├── Components/
├── screenshots/
│   └── preview-1.png
├── Main.qml
├── metadata.desktop
├── theme.conf
├── INSTALL.md
├── LICENSE
└── README.md
```

---

<p>
  <img src="https://api.iconify.design/tabler/license.svg?color=%23FCCB78" width="22" height="22" alt="License" align="absmiddle">
  <strong> License</strong>
</p>

See the [LICENSE](LICENSE) file for licensing information.

---

<p align="center">
  <sub>Crimson SDDM — A different way to enter your desktop.</sub>
</p>

<p align="center">
  <a href="https://tabler.io/icons">Tabler Icons</a> ·
  <a href="https://iconify.design/">Iconify</a> ·
  <a href="https://shields.io/">Shields.io</a>
</p>
