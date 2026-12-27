# Third-party notices

jGlancer includes the following third-party components. Their licence texts ship with the app (its `Licenses` folder,
**Help → About → Third-Party Notices**). The sources of the libraries under the GNU LGPL and the MPL are attached to
every release: `jGlancer-<version>-library-sources.zip`.

| Component | Use | Licence |
|---|---|---|
| [Avalonia](https://avaloniaui.net) 12 (incl. Fluent theme, Skia/HarfBuzz/ANGLE natives) | UI framework | MIT; parts of others: `Avalonia-ThirdPartyNotices.txt`, `Skia-ThirdPartyNotices.txt`, `BSD-ANGLE.txt` |
| [.NET](https://dot.net) 10, [MicroCom](https://github.com/kekekeks/MicroCom) | Runtime, compiled into the app | MIT; parts of others: `DotNet-ThirdPartyNotices.txt` |
| [Inter](https://rsms.me/inter/) via Avalonia.Fonts.Inter | Body text | SIL Open Font License 1.1 — `Licenses/OFL-Inter.txt` |
| [Unbounded](https://github.com/googlefonts/unbounded) | Display and heading text | SIL Open Font License 1.1 — `Licenses/OFL-Unbounded.txt` |
| [JetBrains Mono](https://www.jetbrains.com/lp/mono/) 2.304 | Numbers, sizes, time codes | SIL Open Font License 1.1 — `Licenses/OFL-JetBrainsMono.txt` |
| [Microsoft.Data.Sqlite](https://github.com/dotnet/efcore) with SQLitePCLRaw | Library database | MIT / Apache-2.0 |
| [SQLite](https://sqlite.org) 3.53 | Library database engine | Public domain |
| [CommunityToolkit.Mvvm](https://github.com/CommunityToolkit/dotnet) | View-models | MIT |
| [mpv](https://mpv.io) on Windows (`libmpv-2.dll`, the LGPL build of 2026-12-25 by [zhongfly/mpv-winbuild](https://github.com/zhongfly/mpv-winbuild)) with [FFmpeg](https://ffmpeg.org) | Video and audio playback | mpv LGPL-2.1-or-later, FFmpeg LGPL-3.0-or-later; built without the GPL parts; one separate, replaceable library |
| [mpv](https://mpv.io) 0.42.0 on macOS (`libmpv-2.dylib`, our own LGPL build, `scripts/mpv-macos.ps1`) with [FFmpeg](https://ffmpeg.org) 9.0.3 | Video and audio playback | LGPL-2.1-or-later; built without the GPL parts; one separate, replaceable library |
| The other libraries inside both (libplacebo, libass, dav1d, FreeType, FriBidi, HarfBuzz; on Windows some sixty more) | Decoding, subtitles, drawing | LGPL, MPL-2.0, Apache-2.0, BSD, MIT and similar, each named in `libmpv-ThirdParty.txt` |
| jStretch 1.3.0, © 2026 Nichita Berlean (ryonoi) | Speed and pitch of songs | jStretch Freeware License, closed source (`Licenses/jStretch-LICENSE.txt`); parts inside it: `jStretch-ThirdParty.txt` |
| [ONNX Runtime](https://github.com/microsoft/onnxruntime) | Stem splitting on Windows | MIT; parts of others: `ONNXRuntime-ThirdPartyNotices.txt` |
| [DirectML](https://github.com/microsoft/DirectML) | GPU for stem splitting on Windows | Microsoft Software License Terms (`DirectML-LICENSE.txt`) |
| [Demucs](https://github.com/facebookresearch/demucs) models | Downloaded on request for stem splitting | MIT |
| [Mel-Band RoFormer](https://huggingface.co/KimberleyJSN/melbandroformer) vocals model (Kimberley Jensen) | Downloaded on request for 2 stems at High Quality | MIT |
| [xunit.v3](https://xunit.net) | Tests, not shipped | Apache-2.0 |
