# Security

Please report a security problem privately, through
[GitHub's private reporting](https://github.com/volodya88i/jGlancer/security/advisories/new), not in a public
issue. Include the version, the system and the steps to reproduce it. Anything else that does not work: see "Report a
problem" in the [README](README.md).

## How updates are protected

- The app asks only `api.github.com` for the latest version number. The download address is built from a fixed
  repository and that number, which must look like `1.2.3`; it is never taken from the answer.
- Every release has a signature beside each package, `jGlancer-Setup-<version>.exe.sig` for Windows and
  `jGlancer-<version>-macOS.dmg.sig` for the Mac: ECDSA P-256 over the package's SHA-256 and the version. The public key
  is built into the app; the private key is in no repository.
- The app installs an update only if its signature matches, so a replaced file, or an old signed package offered under a
  new number, is refused and deleted. On the Mac the app that was there is kept until the new one has started.

This protects updates. A first download is protected by GitHub alone: take it only from
[Releases](https://github.com/volodya88i/jGlancer/releases). Neither package carries a paid certificate, so Windows
(SmartScreen) and macOS (Gatekeeper) say they do not know who made it.

## What stays on your computer

- The library, settings and, after a crash, a text about it (the last ten, in the `Logs` folder of jGlancer's data). The
  app sends none of it. A report leaves your computer only when you paste it into a page yourself.
- The app reads your files and changes them only through the actions you choose. It asks for no administrator rights,
  except to install for all users on Windows.
