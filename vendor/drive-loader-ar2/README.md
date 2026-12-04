# The Rytm MKII's Drive Loader (vendored)

Every file here is elekloader's `mods/drive-loader-ar2/` file of the same name, unchanged, from
[elekloader/elekloader](https://github.com/elekloader/elekloader) commit `425d775` (#460: drive-loader-ar2
0.15 on core-ar2 0.24, #459: TELOS's SysEx on `/mods`, the hidden library `/mods/.lib`, and per-project
mods and storage; GPL-2.0-or-later; the Analog Rytm MKII's +Drive mods loader, by Iced-Cream), the
version that passed elkbench's emulator gate and ran on a unit.
Its `page.s`, `mod.json`, `tools/` and docs (`README.md`, `LIBRARY.md`, `PAGE.md`, `PROJECTS.md`,
`STAGE.md`, `TELOS.md`) are not copied: TELOS for the Rytm builds these sources with its own
`ar2/row.s` and `ar2/mod.json`. The loader's design (the `/mods` route, the boot link, the MODS page,
the library, TELOS's SysEx and per-project state) is in its README, PAGE.md, LIBRARY.md, TELOS.md and
PROJECTS.md there. TELOS passes its own version to the loader (`DL_TELOS_VERSION`, `ar2/mod.json`'s
`cflags`), which INFO reports; the loader's own version is the one above.

`page.c`'s comments still describe the loader's own row (MODS, a lightning bolt); in TELOS the row is
`ar2/row.s`'s.

To update them, copy the files from a newer elekloader and note its commit here. A change TELOS needs in
them belongs in elekloader first.
