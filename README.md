# Space Wallpapers · Космічні шпалери

Zoomable NASA space images as a live desktop wallpaper for **Windows** (Lively Wallpaper) and **macOS** (Plash).

Знімки NASA, які можна наближати, як «живі» шпалери для **Windows** (Lively Wallpaper) і **macOS** (Plash).

## 🇺🇦 Як користуватися

1. Відкрийте сайт проєкту (GitHub Pages).
2. Виберіть **Windows** або **macOS**.
3. Виберіть один із 5 знімків телескопа Roman або завантажте своє фото.
4. Встановіть:
   - **Windows:** один раз встановіть [Lively Wallpaper](https://apps.microsoft.com/detail/9ntm2qc6qws7) (безкоштовно, видавець rocksdanister). Потім натисніть «Завантажити для Lively» і перетягніть .zip у вікно Lively. У налаштуваннях Lively відкрийте **Settings → Wallpaper → Wallpaper Input** і виберіть **Mouse**.
   - **macOS:** один раз встановіть [Plash](https://apps.apple.com/app/plash/id1494023538) (безкоштовно). Потім натисніть «Додати в Plash» і ввімкніть **Browsing Mode**.

**Керування:** клік — наблизити · подвійний клік — віддалити · перетягування — рухати · затиснути кнопку — весь знімок.

## 🇬🇧 How to use

1. Open the project site (GitHub Pages).
2. Choose **Windows** or **macOS**.
3. Pick one of 5 Roman Space Telescope images or upload your own photo.
4. Install:
   - **Windows:** install [Lively Wallpaper](https://apps.microsoft.com/detail/9ntm2qc6qws7) once (free, published by rocksdanister). Then click “Download for Lively” and drag the .zip into the Lively window. In Lively open **Settings → Wallpaper → Wallpaper Input** and choose **Mouse**.
   - **macOS:** install [Plash](https://apps.apple.com/app/plash/id1494023538) once (free). Then click “Add to Plash” and turn on **Browsing Mode**.

## How it works

- `index.html` is the picker page. It builds Lively packages (`LivelyInfo.json` + `index.html`) and standalone HTML files right in the browser. Uploaded photos never leave the user's computer.
- `viewer.html` is the full-screen [OpenSeadragon](https://openseadragon.github.io/) viewer. Deep-zoom tiles stream from STScI servers. It finds black mosaic edges by itself and crops them; if it can't, it uses the margins set for each image.
- `gallery.js` holds the list of images. To add one, copy an entry and fill it in from the image's `manifest.dzi`.

## Credits

Images: NASA, STScI, Caltech/IPAC. See [Roman first images](https://science.nasa.gov/mission/roman-space-telescope/first-images/).
Viewer: OpenSeadragon. Packages: JSZip.
This project is not affiliated with NASA.

Code: MIT License.
