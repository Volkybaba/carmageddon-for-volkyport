# Third-party components in this port

- **Dethrace** (dethrace-labs/dethrace) — open-source reimplementation of
  Carmageddon (1997). Licensed under the GNU General Public License v3.0.
  See `DETHRACE-LICENSE`. The `dethrace` binary in this port is built from
  Dethrace v0.11.0 with a small SDL3-to-SDL2 video shim (the shim's SDL3
  library is in `CARMA/lib/libSDL3.so.0`).
- **SDL** — Simple DirectMedia Layer, zlib license.
  The shim library `libSDL3.so.0` is built from SDL 3.5.0 sources.
