<div align="center">

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/icon.png" width="112" alt="jGlancer's icon">

# jGlancer

**Your photos, videos and music. One fast window.**

Browse folders with thousands of files, look at anything with Space, compare, trim, listen, sort.<br>
Free, for Windows and macOS. No account, no ads, no telemetry.

### [Download for Windows or Mac](https://github.com/volodya88i/jGlancer/releases/latest)

[What's new](CHANGELOG.md) · [Install](#install) · [Privacy](#your-files-stay-yours) · [Report a problem](https://github.com/volodya88i/jGlancer/issues) · [Discord](https://discord.gg/YcUzWCpUrP) · [По-русски](#по-русски)

<picture>
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/library-light.png">
  <img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/library-dark.png" width="900" alt="The library: folders on the left, thumbnails of films and landscapes in frames, a preview on the right">
</picture>

</div>

## Why jGlancer

Folders fill up with a bit of everything: a card from the camera, screen recordings, songs, a PDF or two. Usually each kind needs
its own program. jGlancer opens your folders as they are, with nothing to import, and shows all of it in one place.

- **Quick.** Written to stay smooth in large folders, and to leave the processor alone when you are not doing anything.
- **Opens nearly everything.** RAW, HEIC, AVIF, JPEG XL, OpenEXR and Photoshop pictures, MKV, AVI and HDR video, FLAC, Ogg and AIFF songs.
- **Careful with files.** Copies between drives are checked, large ones can be stopped, and what you move, rename or put in the Recycle Bin can be undone.

## What you would not expect from a media browser

**Takes songs apart.** Neural networks (Demucs and Mel-Band RoFormer) split any song into vocals and instrumental, or into drums, bass,
guitar and piano as well. Make a backing track, study a part, sample a beat. It all runs on your own computer: the model is
downloaded once, your music is never uploaded, and there is nothing to pay.

**Finds the words by itself.** Play a song and its text appears beside the cover, moving line by line with the singing where the text is timed.
It comes from your own files or, once you allow that, from lrclib.net. Click a line to jump to it. Texts already found work offline.

**Knows tempo and key.** For one song or a whole folder, then search by them: `bpm:120-128 key:8a` finds what mixes together. Change
the tempo without the pitch, or the pitch without the tempo.

**Searches by how things look.** `color:#3366ff` finds blue photos and videos, Find Similar finds shots like the one you picked.
No tags to write, and no cloud that sees your photos.

**Understands log footage.** One button turns the flat, grey picture of a Sony, Canon, DJI or other camera into normal colors, before you
open an editor.

**Cuts out the best part.** Mark a piece of a video or song and save it. Videos are cut to the exact frame, or, if you prefer, copied
without encoding them again, with no loss at all.

**Looks inside with one key.** Space in Windows Explorer shows a photo, video, song, PDF or Photoshop file at once.

There are good programs for each of these. We made jGlancer because we wanted them in the window where the files already are.

## Photos

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/photo.png" width="900" alt="A photo fills the window, with a histogram in the corner and a filmstrip below">

- Zoom, filmstrip, slideshow, histogram, clipped areas and the color under the pointer.
- Compare up to nine photos at once with linked zoom, and take them out one by one until the best is left.
- Star ratings in XMP files beside your photos. darktable and digiKam read them too, and so does Lightroom for RAW.
- A RAW file and its JPEG count as one photo, and so do an iPhone's Live Photo and its film.

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/compare.png" width="900" alt="Four photos compared side by side">

## Video

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/video.png" width="900" alt="A video with its controls and the filmstrip lying on the picture">

- Step frame by frame, with timecode, frame numbers and chapters. Long videos go on where you left off.
- A preview over the timeline, a waveform of the sound, and any frame saved as a picture.
- See log footage in normal colors: conversions for Sony, Panasonic, Canon, DJI, Apple, Fujifilm and Nikon, or your own `.cube` files.
- Audio tracks, subtitles, speed, and HDR on displays that show it.

## Music

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/song-text.png" width="900" alt="A song's text beside its cover, the line being sung in white">

- Song texts beside the cover, following the song line by line.
- A waveform to zoom into, tempo and key, and a new speed or pitch that still sounds clean.
- Split into 2, 4 or 6 stems, saved as files of their own.
- Loudness, ReplayGain, a mini player, media keys, and backdrops that move with the sound.

<img src="https://github.com/volodya88i/jGlancer/releases/download/v0.8.0/song-oscilloscope.png" width="900" alt="A song playing in front of an oscilloscope in the colors of its cover">

## Finding and sorting

- A grid, a list or columns, two folders side by side, albums, flags, duplicates and a map of what takes the space.
- Search with filters: `size:>100mb`, `date:2024-05`, `res:4k`, `rating:>=3`, `bpm:120-128`.
- Search by color (`color:red`), or let it find the photos that look like this one.

## Keys worth knowing

| Key | What it does |
|---|---|
| **Space** | Look at the selected file. Works in Windows Explorer too |
| **Alt+double-click** (⌥ on Mac) | Open a photo or video in a window of its own |
| **1** to **5**, **0** | Give stars, take them away |
| **Z** | Zoom into a song's waveform |
| **F11** (⌃⌘F on Mac) | Full screen |
| **Shift+Delete** (⌥⌘⌫ on Mac) | Delete for good, after a question |

## Install

**Windows 10 or 11, x64.** Get `jGlancer-Setup-<version>.exe` from [Releases](https://github.com/volodya88i/jGlancer/releases/latest)
and run it. The installer has no paid certificate, so SmartScreen may warn about it: choose "More info", then "Run anyway".

**macOS 14 or later, Apple silicon.** Get `jGlancer-<version>-macOS.dmg` from
[Releases](https://github.com/volodya88i/jGlancer/releases/latest) and drag jGlancer onto Applications. It is not signed with an Apple
Developer ID, so macOS refuses to open it the first time: try it once, then open System Settings → Privacy & Security and
choose "Open Anyway". Macs with an Intel processor are not supported.

jGlancer is still an alpha: it is used every day, but keep copies of files that matter to you. Linux is planned.

## Your files stay yours

jGlancer has no telemetry and changes your media only through the actions you choose. It uses the network in three cases:

- **Updates.** At most once a day it asks GitHub for the number of the latest release. GitHub sees your IP address and the
  app's version, nothing about your files. An update runs only after its signature has been checked. Turn the check off in Settings → General.
- **Stem models.** Downloaded from GitHub when you press Download, once each. The splitting itself happens on your computer.
- **Song texts.** Only if you allow it: for a song without a text of its own, its title, artist, album and length are sent
  to lrclib.net, a free database of song texts.

## Something wrong?

**Help → Report a Problem…** shows what a report would say, copies it and opens [the page for reports](https://github.com/volodya88i/jGlancer/issues),
where you add what happened. The page is public and needs a GitHub account. The app never sends anything by itself, and its
reports leave out your name, folders and file names.

If jGlancer does not even start, the reports are in `%APPDATA%\jGlancer\Logs` on Windows and in
`~/Library/Application Support/io.github.volodya88i.jglancer/Logs` on the Mac. For security problems see [SECURITY.md](SECURITY.md).

## Join in

Want to help with development, hear what is planned, or suggest something? Come to [our Discord](https://discord.gg/YcUzWCpUrP).

## По-русски

jGlancer показывает фото, видео и музыку в одном быстром окне. Папки открываются как есть, импортировать ничего не нужно.
Пробел быстро показывает выбранный файл, до девяти фото можно сравнить рядом.

**Чего не ждёшь от просмотрщика файлов:**

- **Разбирает песни на дорожки.** Нейросети отделяют вокал от музыки или достают барабаны, бас, гитару и пианино. Всё считается на вашем
  компьютере, бесплатно и без ограничений.
- **Сам находит текст песни** и, если он с разметкой по времени, ведёт его строка за строкой вместе с голосом. В интернете ищет, только если вы разрешите.
- **Определяет темп и тональность**, хоть у целой папки, и ищет по ним: `bpm:120-128 key:8a`.
- **Ищет фото и видео по цвету** и находит похожие снимки, ничего не отправляя в облако.
- **Показывает log-видео в нормальных цветах** одной кнопкой.
- **Вырезает кусок видео или песни:** точно по кадру или, если включить в настройках, без перекодирования и потерь.

Программа бесплатная, без рекламы, регистрации и слежки. Интерфейс на русском и английском.

Хотите помочь в разработке, узнать о планах или предложить идею? Заходите в [наш Discord](https://discord.gg/YcUzWCpUrP).

- **Windows 10 и 11, x64:** скачайте `.exe` на [странице загрузки](https://github.com/volodya88i/jGlancer/releases/latest). Если SmartScreen
  предупредит, нажмите «Подробнее», затем «Выполнить в любом случае».
- **macOS 14 и новее, только Apple silicon:** откройте `.dmg` и перетащите jGlancer в «Программы». Попробуйте запустить один раз, затем
  «Системные настройки» → «Конфиденциальность и безопасность» → «Всё равно открыть».

## License

jGlancer is free to use, for private and commercial work alike. Its code is closed: see [LICENSE](LICENSE). Versions up to 0.7.0 were
published under the GNU General Public License 3.0 and stay under it. Parts made by others and their licenses are in
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). The sources of the libraries under the GNU LGPL are attached to every release
(`jGlancer-<version>-library-sources.zip`).

<sub>The pictures show jGlancer on a Mac, with landscapes, films and songs made for them.</sub>
