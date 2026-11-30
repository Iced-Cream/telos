| SPDX-License-Identifier: GPL-2.0-or-later
| TELOS (Model:Cycles, Model:Samples): drive_std_map, which row.s exports on the Digitone mk1 and
| Digitakt mk1; the Models build has no row.s. ColdFire V4; -mcpu=54455.
|
| The build descriptor's flags bit 3 (F_STD_MAP): the boot linker maps a std1 mod's subscriptions
| through the core's std map (core-mc/ms 0.5 "std"), which the descriptor then carries as claims of
| kind 3 (../vendor/drive-loader/dlink.c, std_table). On a core with no std map (0.4) the descriptor
| carries no such claims and a std1 mod is refused 31 (DL_R_STD).
        .globl  drive_std_map
        .set    drive_std_map, 1
