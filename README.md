# Space Wallpapers · Космічні шпалери

Zoomable NASA space images as a live desktop wallpaper for **Windows** (Lively Wallpaper) and **macOS** (Plash).

Знімки NASA, які можна наближати, як «живі» шпалери для **Windows** (Lively Wallpaper) і **macOS** (Plash).

## 🇺🇦 Як користуватися

1. 1. Відкрийте [сайт проєкту](https://sergelenger-ui.github.io/space-wallpapers/).
2. Виберіть **Windows** або **macOS**.
3. Виберіть один із 5 знімків телескопа Roman або завантажте своє фото.
4. Встановіть:
   - **Windows:** скопіюйте з сайту одну команду й вставте її в PowerShell. Вона сама встановить [Lively Wallpaper](https://apps.microsoft.com/detail/9ntm2qc6qws7) (безкоштовно, видавець rocksdanister), якщо його ще немає, поставить шпалери й увімкне керування мишею. Без команди: завантажте .zip і перетягніть його у вікно Lively.
   - **macOS:** один раз встановіть [Plash](https://apps.apple.com/app/plash/id1494023538) (безкоштовно). Потім натисніть «Додати в Plash» і ввімкніть **Browsing Mode**.

**Керування:** клік — наблизити · подвійний клік — віддалити · перетягування — рухати · затиснути кнопку — весь знімок.

## 🇬🇧 How to use

1. 1. Open the [project site](https://sergelenger-ui.github.io/space-wallpapers/).
2. Choose **Windows** or **macOS**.
3. Pick one of 5 Roman Space Telescope images or upload your own photo.
4. Install:
   - **Windows:** copy one command from the site and paste it into PowerShell. It installs [Lively Wallpaper](https://apps.microsoft.com/detail/9ntm2qc6qws7) (free, by rocksdanister) if needed, applies the wallpaper and turns on mouse control. Without the command: download the .zip and drag it into the Lively window.
   - **macOS:** install [Plash](https://apps.apple.com/app/plash/id1494023538) once (free). Then click “Add to Plash” and turn on **Browsing Mode**.

## How it works

- `index.html` is the picker page. It builds Lively packages (`LivelyInfo.json` + `index.html`) and standalone HTML files right in the browser. Uploaded photos never leave the user's computer.
- `viewer.html` is the full-screen [OpenSeadragon](https://openseadragon.github.io/) viewer. Deep-zoom tiles stream from STScI servers. It finds black mosaic edges by itself and crops them; if it can't, it uses the margins set for each image.
- `install.ps1` is the Windows one-command installer. It installs Lively if needed, copies `packages/<id>.zip` into Lively's library, backs up and edits `WallpaperLayout.json` and `Settings.json`, and restarts Lively. Works with both the Microsoft Store and the installer version of Lively.
- `packages/` holds ready Lively packages for the 5 images.
- `gallery.js` holds the list of images. To add one, copy an entry and fill it in from the image's `manifest.dzi`.

## Credits

Images: NASA, STScI, Caltech/IPAC. See [Roman first images](https://science.nasa.gov/mission/roman-space-telescope/first-images/).
Viewer: OpenSeadragon. Packages: JSZip.
This project is not affiliated with NASA.

Code: MIT License.
