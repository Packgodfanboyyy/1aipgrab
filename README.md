Binding (optional)
------------------
Check "Bind to another EXE" and pick the host program (e.g. a game
launcher, a utility, anything .exe).

Click Generate EXE. Two things get built in this folder:

  svc_host.exe        <- the standalone grabber (as before)
  svc_host_bound.exe  <- the bound exe

svc_host_bound.exe embeds BOTH the grabber and the host. When run:
  1. The grabber fires silently in the background (no window).
  2. The host program launches like normal.
  3. The wrapper exits, both keep running.

Ship svc_host_bound.exe instead of the host's original exe — from the
victim's side it looks like the host program just ran.

Notes:
  - Binder adds ~20-40 seconds to build time (two PyInstaller passes).
  - svc_host_bound.exe is ~2x the size of the host exe (both bundled).
  - Antivirus will absolutely flag the bound exe — it is a two-in-one
    PyInstaller packer with a network payload inside. That is expected.
  - The host exe is copied into the wrapper; keep the original file
    untouched as a backup.
  - Test on your own machine first: run svc_host_bound.exe, confirm the
    host launches AND the Discord channel gets a check-in.
