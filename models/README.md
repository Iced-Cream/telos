# telos on the Model:Cycles and Model:Samples

OS 1.13, on elekloader's core-mc 0.4 and core-ms 0.4 or newer. The two Models are one board, so one build
serves both (`mc/` and `ms/`, with `TELOS_MC` or `TELOS_MS`), and it is the Digitakt mk1's sources (built
with `TELOS_DT1` too): everything in the main README holds, with the differences below.

## Install

Build your OS with the core and this folder's TELOS for your Model (elekloader needs the profile's
`drive_align`), flash it, then send mods over USB:

```bash
python tools/telos.py unit --device model-cycles --port "Model:Cycles" add MOD.elemod ...
```

```bash
python tools/telos.py unit --device model-cycles --port "Model:Cycles" restart
```

(`--device model-samples` on the Model:Samples.)

## The page

The Models have no SETTINGS row for it and no YES, NO or arrow keys:

- **FUNCTION + SETTINGS** opens MODS (TELOS), over whatever is on the screen.
- **TRIG 14 / TRIG 15** (or any knob) move up and down.
- **FUNCTION** switches the mod on or off for the next boot, or runs APPLY & RESTART on the last row;
  **TRIG 13 / TRIG 16** switch it off / on.
- **BACK** closes the page. PLAY, STOP and TEMPO stay the sequencer's.

LOAD PROJECT MODS? answers the same way: FUNCTION loads the project's mods and restarts, BACK keeps the
running ones. Stock asks its own questions first when the project was changed ("Save ... before
loading?", "Any changes will be lost"); TELOS adds none.

## What differs from the Digitakt

- **The store** is a file on the +Drive, `/telos/store`, and the projects' lists `/telos/projects`, as on
  the Digitakt mk1 (`../digitakt/store.c`). Format +Drive erases them.
- **Memory.** The mods run from what the flashed build leaves of core's 256 KB (0x47E00000-0x47E40000):
  TELOS itself takes about 70 KB of it. The link's scratch (staging 512 KB at 0x47000000, heap 1 MB at
  0x47080000) is used only at the boot's link: on the Model:Cycles it is in the bulk area, on the
  Model:Samples in DDR above the sample pool's buffers, which no OS instruction names. A mod's `regions`
  may be in `ddr`, or on the Model:Cycles also `bulk`.
- **No stock copy**: stock bytes are read from RAM as the OS has them at the link, with the build
  descriptor's shadow over the flashed build's sites, as on the Digitakt II.
- **Projects.** core-mc's events run in the job task: a SAVE (and the empty slot a load fills with a new
  project) writes the slot's list, a LOAD PROJECT reads it. The boot's own project comes from the
  battery-backed memory with no event, so a restart for a project's mods is checked 60 ticks after the
  boot, as on the Digitakt.
- **Uploads** run in the MIDI task as everywhere. A DATA's write rewrites a 16 KB block of the +Drive, so
  the host waits up to 30 s for each reply on these devices (`TELOS_TIMEOUT`).
- **std1 mods** link through the core's std map: `std.s` exports `drive_std_map` (as `row.s` on the
  Digitone mk1), so the build descriptor carries core-mc/ms 0.5's map. On core 0.4, which has none, a
  std1 mod is refused 31.
- **The screen calls** are the Models' (`fw_fill`, `fw_text` with a font object made from the small
  glyphs, 9 rows tall: telos.h maps the Digitakt's names onto them).

## Checked

In digiemu (both Models, its DIN MIDI for the SysEx), with core-mc 0.4 and core-ms 0.4:

- format, hello-marker and site-check sent and listed; after a restart both loaded, hello-marker's square
  drawn and site-check's own code site counting;
- the page: FUNCTION + SETTINGS, both mods ON, FUNCTION to `-OFF`, APPLY & RESTART, and the next boot
  linked only the one left on;
- crash-check (crashes the UI task on its 30th tick): the next boot skipped the store's mods (skip 2);
- a SAVE to slot 02, hello-marker switched off and a restart, then LOAD of slot 02: LOAD PROJECT MODS?
  `+HELLO MARKER`, FUNCTION restarted with both loaded (Model:Samples: after stock's two questions);
- Model:Samples: no write from the OS to 0x46800000-0x47E00000 during a boot (only TELOS's link).

`site-check` and `crash-check` here are the test mods; `examples/hello-marker-model` is elekloader's.

## Not yet

- Anything on a unit.
- The scratch on a Model:Samples while samples load and play (checked in a boot only).
