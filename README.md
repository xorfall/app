# Harness and Imece for Windows x64

Preview `windows-x64-20261214-072926-f63bf0dd` · AMD64 · [Release notes](https://github.com/xorfall/app/releases/tag/windows-x64-20261214-072926-f63bf0dd)

## Download from a repository mirror

1. Download the full [main.zip](https://github.com/xorfall/app/archive/refs/heads/main.zip). Extract it to a short writable path, for example `C:\Tools`. Keep the entire `app-main` folder together.
2. Double-click **Prepare.cmd** inside `app-main`. It combines 11 parts, verifies the ZIP's SHA-256 and extracts it locally with Windows certutil, findstr and tar. Allow 4 GB of free space. No network, admin access, Node or compiler is required. Use an empty folder for a new download.
3. In **Windows-AMD64**, open **Harness Offline.cmd** and add your private model server in Settings → Models. Use **Imece Offline.cmd** for team work with the same offline profile. Keep the launchers beside the two application folders.

Check `VERSION.txt` for the build your mirror returned. Compare its digest with a trusted record. The checksum below covers the inner application ZIP. The enclosing branch ZIP may change.

## Direct download

[Download for Windows x64](https://github.com/xorfall/app/releases/download/windows-x64-20261214-072926-f63bf0dd/Harness-Imece-win32-x64.zip) · [SHA-256 checksum](https://github.com/xorfall/app/releases/download/windows-x64-20261214-072926-f63bf0dd/SHA256SUMS)

Extract the direct ZIP and follow step 3. For the ordinary profile, run `Imece\Imece.exe` or `Harness\Harness.exe`. Test with a sample project before working with real files. The applications are portable and do not update themselves.

`928cb9dd325fac7e1e131a7ae308a8091e76ea1ed5815595d96234057f71c2f9`
