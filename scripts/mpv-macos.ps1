# Builds the LGPL libmpv for macOS (Apple silicon) from source (W-150, owner 2026-12-16): mpv without GPL parts
# (-Dgpl=false), FFmpeg without --enable-gpl, and the libraries they need, all static inside one libmpv-2.dylib (like
# Windows' libmpv-2.dll, W-32) that runs on macOS 14 and later. Every source is pinned by URL and SHA-256 (libplacebo
# by its git commit). Needs network once, Xcode's command line tools and Homebrew's meson, ninja and pkg-config
# (`brew install meson ninja pkg-config nasm`). Homebrew's own libraries are never linked: pkg-config only looks in
# our prefix. Output: build/deps/mpv-lgpl-macos/libmpv-2.dylib (about 15 minutes on an M4 Pro).
param([switch]$Clean)
$ErrorActionPreference = "Stop"
. "$PSScriptRoot/common.ps1"
if ($OnWindows) { throw "mpv-macos.ps1 builds the macOS libmpv; Windows uses deps.ps1's prebuilt one" }

# The archives and commits, also collected for the releases (library-sources.ps1).
. "$PSScriptRoot/mpv-sources.ps1"
$sources = $MpvMacSources
$placebo = $MpvMacPlacebo

$root = Join-Path (Get-Location) "build/deps/mpv-macos"
$downloads = Join-Path $root "downloads"
$src = Join-Path $root "src"
$prefix = Join-Path $root "prefix"
$target = Join-Path (Get-Location) "build/deps/mpv-lgpl-macos"
if ($Clean) { Remove-Item -Recurse -Force $src, $prefix, $target -ErrorAction SilentlyContinue }
New-Item -ItemType Directory -Force $downloads, $src, $prefix | Out-Null
foreach ($tool in "meson", "ninja", "pkg-config", "clang", "git", "python3") {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "$tool is missing (see the header of this script)" }
}

# Only our prefix: never Homebrew's libraries, never newer than the oldest macOS the app supports.
$env:MACOSX_DEPLOYMENT_TARGET = "14.0"
$env:PKG_CONFIG_LIBDIR = "$prefix/lib/pkgconfig"
Remove-Item Env:PKG_CONFIG_PATH -ErrorAction SilentlyContinue
$env:CC = "clang"; $env:CXX = "clang++"
$env:CFLAGS = "-mmacosx-version-min=14.0 -O2"; $env:CXXFLAGS = $env:CFLAGS; $env:LDFLAGS = "-mmacosx-version-min=14.0"
$jobs = [Environment]::ProcessorCount

function Invoke-Step([string]$what, [scriptblock]$action) {
    # Shown, never returned: callers use their own return values.
    Write-Host "== $what"
    & $action | Out-Host
    if ($LASTEXITCODE -ne 0) { throw "$what failed ($LASTEXITCODE)" }
}

function Get-Source($source) {
    $archive = Join-Path $downloads $source.File
    if (-not (Test-Path $archive)) {
        Invoke-Step "download $($source.File)" { curl -sSfL -o $archive $source.Url }
    }
    $actual = (Get-FileHash $archive -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $source.Sha) { throw "$($source.File): SHA-256 $actual, expected $($source.Sha)" }
    $dir = Join-Path $src $source.Name
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory $dir | Out-Null
        Invoke-Step "unpack $($source.File)" { tar -xf $archive -C $dir --strip-components 1 }
    }
    $dir
}

function Build-Meson($name, $dir, [string[]]$options, [string]$library = "static") {
    $build = Join-Path $dir "_build"
    if (Test-Path (Join-Path $build ".installed")) { Write-Host "== ${name}: built"; return }
    Remove-Item -Recurse -Force $build -ErrorAction SilentlyContinue
    Invoke-Step "configure $name" {
        meson setup $build $dir --prefix $prefix --libdir lib --buildtype release --default-library $library `
            --prefer-static --wrap-mode nodownload -Db_ndebug=true @options
    }
    Invoke-Step "build $name" { meson install -C $build --quiet }
    New-Item -ItemType File (Join-Path $build ".installed") | Out-Null
}

$dir = @{}
foreach ($source in $sources) { $dir[$source.Name] = Get-Source $source }

$placeboDir = Join-Path $src "libplacebo"
if (-not (Test-Path $placeboDir)) {
    Invoke-Step "clone libplacebo $($placebo.Tag)" { git clone -q --depth 1 --branch $placebo.Tag $placebo.Url $placeboDir }
}
Invoke-Step "libplacebo submodules" { git -C $placeboDir submodule -q update --init --depth 1 @($placebo.Submodules) }
$head = (git -C $placeboDir rev-parse HEAD).Trim()
if ($head -ne $placebo.Commit) { throw "libplacebo: commit $head, expected $($placebo.Commit)" }

Build-Meson dav1d $dir.dav1d @("-Denable_tools=false", "-Denable_tests=false", "-Denable_examples=false")
Build-Meson freetype $dir.freetype @("-Dharfbuzz=disabled", "-Dpng=disabled", "-Dbrotli=disabled", "-Dbzip2=disabled", "-Dzlib=disabled", "-Dtests=disabled")
Build-Meson fribidi $dir.fribidi @("-Ddocs=false", "-Dtests=false", "-Dbin=false")
Build-Meson harfbuzz $dir.harfbuzz @("-Dfreetype=enabled", "-Dglib=disabled", "-Dgobject=disabled", "-Dcairo=disabled", "-Dicu=disabled",
    "-Dchafa=disabled", "-Dcoretext=disabled", "-Dtests=disabled", "-Ddocs=disabled", "-Dutilities=disabled", "-Dintrospection=disabled")
Build-Meson libass $dir.libass @("-Dfontconfig=disabled", "-Dcoretext=enabled", "-Ddirectwrite=disabled", "-Dlibunibreak=disabled",
    "-Dtest=disabled", "-Dcompare=disabled", "-Dprofile=disabled", "-Dfuzz=disabled", "-Dcheckasm=disabled")
Build-Meson libplacebo $placeboDir @("-Dvulkan=disabled", "-Dopengl=enabled", "-Dd3d11=disabled", "-Dglslang=disabled", "-Dshaderc=disabled",
    "-Dlcms=disabled", "-Ddovi=enabled", "-Dlibdovi=disabled", "-Dxxhash=disabled", "-Dunwind=disabled", "-Ddemos=false", "-Dtests=false")

# FFmpeg: LGPL (no --enable-gpl, no --enable-nonfree), nothing detected by chance, VideoToolbox and AudioToolbox on.
$ffmpegBuild = Join-Path $dir.ffmpeg "_build"
if (-not (Test-Path (Join-Path $ffmpegBuild ".installed"))) {
    Remove-Item -Recurse -Force $ffmpegBuild -ErrorAction SilentlyContinue
    New-Item -ItemType Directory $ffmpegBuild | Out-Null
    Push-Location $ffmpegBuild
    try {
        Invoke-Step "configure ffmpeg" {
            ../configure --prefix=$prefix --cc=clang --cxx=clang++ --enable-static --disable-shared --enable-pic `
                --disable-programs --disable-doc --disable-debug --disable-autodetect --disable-avdevice `
                --enable-videotoolbox --enable-audiotoolbox --enable-zlib --enable-iconv --enable-libdav1d `
                --enable-pthreads --extra-cflags="-mmacosx-version-min=14.0" --extra-ldflags="-mmacosx-version-min=14.0" `
                --pkg-config-flags=--static
        }
        if (Select-String -Path config.h -Pattern "#define CONFIG_GPL 1" -Quiet) { throw "FFmpeg was configured as GPL" }
        Invoke-Step "build ffmpeg" { make -j $jobs install }
    }
    finally { Pop-Location }
    New-Item -ItemType File (Join-Path $ffmpegBuild ".installed") | Out-Null
}

# mpv 0.42 builds its Swift code only with Vulkan in mind: view.swift names MetalLayer (compiled with Vulkan only).
# Without Vulkan that check can never match; it is fenced off so the Swift part compiles.
$view = Join-Path $dir.mpv "video/out/mac/view.swift"
$viewText = [IO.File]::ReadAllText($view)
$unfenced = "        if let metalLayer = layer as? MetalLayer {`n            return !metalLayer.isOpaque`n        }`n"
if ($viewText.Contains($unfenced) -and -not $viewText.Contains("#if HAVE_VULKAN`n$unfenced")) {
    [IO.File]::WriteAllText($view, $viewText.Replace($unfenced, "#if HAVE_VULKAN`n$unfenced#endif`n"))
}
elseif (-not $viewText.Contains("#if HAVE_VULKAN`n$unfenced")) { throw "mpv's view.swift changed: check the MetalLayer fence" }

# libmpv: LGPL, the render API with OpenGL (the app draws the video, W-33), VideoToolbox decoding, Core Audio.
# Swift on: mpv 0.42's Cocoa code (needed for gl-cocoa and VideoToolbox's zero-copy OpenGL interop) includes its
# Swift header; the Swift runtime is the system's. mpv's own windows (cocoa-cb) stay off.
# macOS keeps iconv in the system's libiconv (not libc, no static copy): linked by name so meson finds it.
$env:LDFLAGS = "$env:LDFLAGS -liconv"
Build-Meson mpv $dir.mpv -library shared -options @("-Dgpl=false", "-Dlibmpv=true", "-Dcplayer=false", "-Dtests=false",
    "-Dbuild-date=false", "-Dmanpage-build=disabled", "-Dhtml-build=disabled", "-Dpdf-build=disabled",
    "-Dlua=disabled", "-Djavascript=disabled", "-Dlibarchive=disabled", "-Dlibbluray=disabled", "-Ddvdnav=disabled",
    "-Dcdda=disabled", "-Drubberband=disabled", "-Dzimg=disabled", "-Dvapoursynth=disabled", "-Duchardet=disabled",
    "-Dlcms2=disabled", "-Djpeg=disabled", "-Dsdl2-audio=disabled", "-Dsdl2-video=disabled", "-Dsdl2-gamepad=disabled", "-Dlibcurl=disabled",
    "-Dsubrandr=disabled", "-Davfoundation=disabled", "-Dlibavdevice=disabled", "-Dvulkan=disabled",
    "-Dshaderc=disabled", "-Dspirv-cross=disabled", "-Dswift-build=enabled", "-Dmacos-cocoa-cb=disabled",
    "-Dmacos-media-player=disabled", "-Dmacos-touchbar=disabled", "-Dcoreaudio=enabled", "-Dcocoa=enabled",
    "-Dgl=enabled", "-Dgl-cocoa=enabled", "-Dplain-gl=enabled", "-Dvideotoolbox-gl=enabled", "-Dvideotoolbox-pl=disabled",
    "-Diconv=enabled", "-Dzlib=enabled")

# One file, found beside the app: libmpv-2.dylib, its install name @rpath-free (.NET loads it by path).
New-Item -ItemType Directory -Force $target | Out-Null
$built = Get-Item "$prefix/lib/libmpv.2.dylib"
Copy-Item $built.FullName (Join-Path $target "libmpv-2.dylib") -Force
$library = Join-Path $target "libmpv-2.dylib"
# FFmpeg and mpv keep their configure line and folders in the library: the folder they were built in becomes a neutral one
# of the same length, so nothing in the file moves.
$here = (Get-Location).Path
$neutral = "/opt/jglancer".PadRight($here.Length, "/")
if ($neutral.Length -ne $here.Length) { throw "The repository's path is too short to be replaced: $here" }
$latin = [Text.Encoding]::GetEncoding(28591)
[IO.File]::WriteAllBytes($library, $latin.GetBytes($latin.GetString([IO.File]::ReadAllBytes($library)).Replace($here, $neutral)))
Invoke-Step "install name" { install_name_tool -id "@loader_path/libmpv-2.dylib" $library }
Invoke-Step "sign" { codesign --force --sign - $library }
$links = otool -L $library | Select-Object -Skip 2 | ForEach-Object { $_.Trim() }
$foreign = $links | Where-Object { $_ -notmatch "^(/usr/lib/|/System/Library/)" }
if ($foreign) { throw "libmpv links libraries outside the system: $($foreign -join ', ')" }
"libmpv: $library ({0:N1} MB), links only system libraries" -f ((Get-Item $library).Length / 1MB)
