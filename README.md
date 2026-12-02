# CHOPPAH for M-VAVE SMK-37 Pro — beta

An unofficial port of [CHOPPAH](https://github.com/profikid/fm1-break-choppah) (profikid's Amen-break chopper for the
M-VAVE FM-1) to the **M-VAVE SMK-37 Pro** keyboard, made with the
[fm1-to-smk37 port kit](https://github.com/genkigenki/fm1-to-smk37). **Beta: tested on one unit only.**

- 6 built-in breaks; white keys = slices (velocity, hold to loop), black keys = MATHCORE scenes
- 16 pads = performance FX (rolls, reverse, glitch, half, tape stop, gate, filter, dub, FX library), velocity = amount
- K1 MASTER in dB, new PAN, faders A/B (level, DJ filter, FX wet, gate / swing, complexity, fill, roll)
- Pitch wheel ±12 semitones (calibration: GLOBAL page, KNOB BANK three times), mod wheel = filter throw
- The FM-1 build of CHOPPAH stays byte-identical; the SMK code is behind `BOARD=smk37`

Full control table: `SMK37.md` in the source (see below).

## Before you install

1. **Make a full flash backup first.** Do not flash anything without one. Follow section 3, "Full flash backup", of the
   port kit's [update and recovery guide](https://github.com/genkigenki/fm1-to-smk37/blob/main/docs/02-update-and-recovery.md):
   two 1 MiB dumps with the same SHA-256, `trimdat` at offset `0xC1224`, kept in two places. The ranges
   `0xC0000-0xC1FFF` (Bluetooth pairing and calibration) and `0xFF000-0xFFFFF` are unique to your unit; the dump is
   the only way back if they are ever damaged. One command on Linux, with a check:
   [smk37-first-backup](https://github.com/anilalperoner/smk37-first-backup).
2. **Start from the stock firmware, M-VAVE V016** (`SMK-37 Pro_016`). If another custom firmware is installed (Skiff,
   AMB-1, OpenVALive ...), go back to V016 first, then install CHOPPAH.

## Install

Download `choppah-smk37.fwsc` from the [releases](../../releases), check its SHA-256 (`SHA256.txt`), then with the
port kit's installer:

```
python3 fm1_install.py choppah-smk37.fwsc
```

(needs `pip install mido python-rtmidi`; on the SMK-37 the installer uses the classic, whole-package install).

**What it writes:** only the app area, the loader and the settings area. **It never touches the Bluetooth pairing or
the calibration data** (`0xC0000-0xC1FFF`), nor the other protected ranges; the firmware's flash code refuses those
addresses by itself.

**Back to stock:** install M-VAVE's `SMK-37 Pro_016.fwsc` the same way.

**Tested round trip** (2 Dec 2026, one unit): CHOPPAH beta 1 → stock V016 → CHOPPAH beta 1, both with this installer
(classic install, no errors). Earlier the same unit went Skiff → V016 → CHOPPAH.

Flashing is at your own risk.

## Source

The source is three patch series on top of the upstream projects (CHOPPAH `8068c7a`, fm1-base `c8e0599`,
felucca-bsp `18eadad`), in `choppah-smk37-pro-beta1-source.zip` on the release. Unzip it and run `sh apply.sh`: it clones
the upstream projects and applies the patches; `BOARD=smk37 ./build.sh` then rebuilds the release image bit-for-bit.

## Known issues (beta 1)

- FX library pads (12–16): after a hit all pad LEDs light up
- Hold-to-loop on white keys works on some keys only
- MATHCORE keeps playing after SEQ stop in some cases
- TAP page BPM digits clipped while a pad is held; LOOP page text overflows
- HALF/DOUBLE and TAPE STOP: knob changes while held don't stick

## Contributing

- **Found a problem?** Open an [issue](../../issues): your model (Pro / Elite / MKE-P37), the firmware you came from,
  what you did and what happened. A photo of the screen helps.
- **Have a fix?** The source is the patch series in the release's source zip: run `sh apply.sh`, change the code on
  the `smk37` branches, `BOARD=smk37 ./build.sh` (the FM-1 build must stay byte-identical: `./build.sh`), then attach
  your patches (`git format-patch`) to an issue or open a pull request here.
- Test on a real SMK-37 with a full flash backup made first, and say which unit you tested on.

## Port your own

How this port was made, step by step: [smk37-porting-guide](https://github.com/anilalperoner/smk37-porting-guide).
A starter firmware that reads every control: [hello-smk37](https://github.com/anilalperoner/hello-smk37).

## Licences and credits

CHOPPAH (profikid), fm1-base (Charles Vestal), felucca-bsp (hugelton), SMK-37 board layer (genkigenki) — each under its
own licence (MPL-2.0 / Apache-2.0 / GPL-3.0, see the upstream repositories); these patches follow the files they change.
Not affiliated with M-VAVE. No M-VAVE firmware is included.
