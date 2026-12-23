# D2XXUnit for modern Delphi

FTDI's D2XX Delphi unit, updated for Unicode Delphi and Win64.

> **This is FTDI's original code, not a rewrite.**
> The code base is the original unit published on
> [FTDI's Delphi examples page](https://ftdichip.com/software-examples/code-examples/delphi-examples/).
> Functional changes are limited to what is necessary for it to work correctly
> on newer Delphi versions and Win64.

## What changed

- `AnsiChar` / `PAnsiChar` for all strings exchanged with `ftd2xx.dll`
- pointer-sized `TFT_Handle` instead of `DWord` (required on Win64)
- unit names in `uses` updated for current Delphi versions
- formatting cleaned up (cosmetic only)

Public function names are unchanged.

If your code passes `array of Char` or keeps the handle in a `DWord`, update it.

## Requirements

- Delphi XE2 or later (the unit uses scoped names such as `Winapi.Windows`)
- Windows with the FTDI D2XX driver installed
- `ftd2xx.dll` matching your application (x86 or x64), not included here

Built with Delphi 12 and 13. Tested on an FT232R, Win32 and Win64.

**EEPROM programming is untested. Use it at your own risk.**

## Copyright and Attribution

Original D2XX Delphi interface unit provided by
Future Technology Devices International Limited (FTDI),
which retains all rights to the original code.

Original source: https://ftdichip.com/software-examples/code-examples/delphi-examples/

This is an unofficial, modified version.
Not affiliated with or endorsed by FTDI. Provided as is, without warranty.
