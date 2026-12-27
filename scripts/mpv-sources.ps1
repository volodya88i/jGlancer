# The sources of the two libmpv builds jGlancer ships (W-32, W-150): what mpv-macos.ps1 builds the Mac's from, and the
# revisions the Windows build was made of. library-sources.ps1 puts them all beside a release, as the GNU LGPL asks.

# macOS: our own build. Every archive is pinned by URL and SHA-256, libplacebo by its commit.
$MpvMacSources = @(
    @{ Name = "dav1d";    File = "dav1d-1.5.5.tar.xz";     Sha = "ca96b1d0ba3f01f55de7231d775892b64994ba061aaeeaaa4f662a390b3abf9e"; Url = "https://download.videolan.org/pub/videolan/dav1d/1.5.5/dav1d-1.5.5.tar.xz" }
    @{ Name = "freetype"; File = "freetype-2.15.0.tar.xz"; Sha = "93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5"; Url = "https://download.savannah.gnu.org/releases/freetype/freetype-2.15.0.tar.xz" }
    @{ Name = "fribidi";  File = "fribidi-1.0.18.tar.xz";  Sha = "1de5e8073d035388b71d0b2d452b1da1f8caeea8a7702997b401fe1b6250727f"; Url = "https://github.com/fribidi/fribidi/releases/download/v1.0.18/fribidi-1.0.18.tar.xz" }
    @{ Name = "harfbuzz"; File = "harfbuzz-15.2.0.tar.xz"; Sha = "e2ec49090744383cdbe7df808c1cedaafba06a97be8dc4211fe546ba585f12cb"; Url = "https://github.com/harfbuzz/harfbuzz/releases/download/15.2.0/harfbuzz-15.2.0.tar.xz" }
    @{ Name = "libass";   File = "libass-0.17.5.tar.xz";   Sha = "2dca25c0e0c837ddf00b52011b3f82cac1e4ddd3ad018227806b0c2288864acc"; Url = "https://github.com/libass/libass/releases/download/0.17.5/libass-0.17.5.tar.xz" }
    @{ Name = "ffmpeg";   File = "ffmpeg-9.0.3.tar.xz";    Sha = "ca9648b3add91f598ae8fecdddc18d8e58adc210efff22fd14a3ed39664aa7da"; Url = "https://ffmpeg.org/releases/ffmpeg-9.0.3.tar.xz" }
    @{ Name = "mpv";      File = "mpv-0.42.0.tar.gz";      Sha = "bcfebbfa2b65a6d88dc97ea18117831072373e38b5785a2afb874ed4df5070dd"; Url = "https://github.com/mpv-player/mpv/archive/refs/tags/v0.42.0.tar.gz" }
)
$MpvMacPlacebo = @{ Url = "https://github.com/haasn/libplacebo.git"; Tag = "v7.387.0"; Commit = "275f7dea27924cdd34ab2e6c20e448b6bc4fab65"
    Submodules = @("3rdparty/glad", "3rdparty/jinja", "3rdparty/markupsafe", "3rdparty/fast_float",
        # Headers only: libplacebo always compiles its Vulkan stubs.
        "3rdparty/Vulkan-Headers") }

# Windows: mpv-dev-lgpl-x86_64-20261225-git-af4a2cd749 of zhongfly/mpv-winbuild (scripts/deps.ps1). mpv, FFmpeg and
# libplacebo name their revisions inside the library; the build takes the newest revision of everything else, so theirs
# are the newest of that day. The first two are the build's own scripts, which name every other part.
$MpvWindowsSources = @(
    @{ Name = "mpv-winbuild";       Commit = "1379aa1e4041613cf63c2b98a0bb4faddce84128"; Url = "https://github.com/zhongfly/mpv-winbuild/archive/{0}.tar.gz" }
    @{ Name = "mpv-winbuild-cmake"; Commit = "75033c1e5b207aee88d0c44a5839331ba64dfb5d"; Url = "https://github.com/shinchiro/mpv-winbuild-cmake/archive/{0}.tar.gz" }
    @{ Name = "mpv";                Commit = "af4a2cd74959d5f734f3d772dae7362c661cf740"; Url = "https://github.com/mpv-player/mpv/archive/{0}.tar.gz" }
    @{ Name = "ffmpeg";             Commit = "efe92f047577106c636ad4eb62b2814ac41f32f2"; Url = "https://github.com/FFmpeg/FFmpeg/archive/{0}.tar.gz" }
    @{ Name = "libplacebo";         Commit = "aaafef9d3f42daadb89511a04a83f6355443abae"; Url = "https://github.com/haasn/libplacebo/archive/{0}.tar.gz" }
    @{ Name = "fribidi";            Commit = "15393e4937aa95bcf865d92143735746aeb654fa"; Url = "https://github.com/fribidi/fribidi/archive/{0}.tar.gz" }
    @{ Name = "openal-soft";        Commit = "a4e571f67b1a0315d31585aea88609260d7402ab"; Url = "https://github.com/kcat/openal-soft/archive/{0}.tar.gz" }
    @{ Name = "vapoursynth";        Commit = "e46204429041e95a881b61eedddd46c08f9a307c"; Url = "https://github.com/vapoursynth/vapoursynth/archive/{0}.tar.gz" }
    @{ Name = "subrandr";           Commit = "caf1dc6b85ed47da45a0e33185c4fbfb1adb5616"; Url = "https://github.com/afishhh/subrandr/archive/{0}.tar.gz" }
    @{ Name = "libbluray";          Commit = "c0aaaab2150192aa329dd11c5531db545e5d902b"; Url = "https://code.videolan.org/videolan/libbluray/-/archive/{0}/libbluray-{0}.tar.gz" }
    @{ Name = "libudfread";         Commit = "8394f9d70c83138e87a688b65af07f4caa6119ec"; Url = "https://code.videolan.org/videolan/libudfread/-/archive/{0}/libudfread-{0}.tar.gz" }
    @{ Name = "libssh";             Commit = "61243d661d938c8aada4983039ec05ce31822b2d"; Url = "https://gitlab.com/libssh/libssh-mirror/-/archive/{0}/libssh-mirror-{0}.tar.gz" }
    @{ Name = "lame";               Commit = "9a5b35c430a2e6d150d65a96c7d7acdd64962a8f"; Url = "https://gitlab.com/shinchiro/lame/-/archive/{0}/lame-{0}.tar.gz" }
    @{ Name = "soxr";               Commit = "945b592b70470e29f917f4de89b4281fbbd540c0"; Url = "https://gitlab.com/shinchiro/soxr/-/archive/{0}/soxr-{0}.tar.gz" }
    @{ Name = "uchardet";           Commit = "06029ec3340cdf6bf9a6a537dafb3f39eda0560e"; Url = "https://gitlab.freedesktop.org/uchardet/uchardet/-/archive/{0}/uchardet-{0}.tar.gz" }
    @{ Name = "libiconv";           Commit = "1.19.1"; Url = "https://ftp.gnu.org/pub/gnu/libiconv/libiconv-{0}.tar.gz" }
)
