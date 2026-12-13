# PullHandles

[English](#english) | [Česky](#česky)

## English

Parametric pull handle with finger grooves, modelled in OpenSCAD for FDM
printing.

| File | Screw spacing | Length |
|---|---|---|
| `output/pull_handle_100.stl` | 80 mm | 100 mm |
| `output/pull_handle_125.stl` | 105 mm | 125 mm |
| `output/pull_handle_150.stl` | 130 mm | 150 mm |

All are 36 mm deep and 16 mm wide.

- **Screws:** M4 socket head, inserted from the front and sunk into the handle,
  8 mm of material under the head. For countersunk screws set
  `head = "countersunk"` and `head_d = 8.6`.
- **Printing:** lying on its side, exactly as the STL is saved, no supports,
  4 walls recommended. The only overhangs are short bridges (about 3 mm at
  most) on top of the screw holes.
- **Building:** the model needs
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Clone it next
  to this project and add the parent folder to `OPENSCADPATH`. `render.ps1`
  renders all three STL files.

The style follows "Classic Pull Handles With Finger Grips" by BATTCAVE
(MakerWorld). The geometry here is modelled from scratch; the original files are
not part of this repository.

## Česky

Parametrické madlo s prohlubněmi pro prsty, namodelované v OpenSCADu pro FDM
tisk.

| Soubor | Rozteč šroubů | Délka |
|---|---|---|
| `output/pull_handle_100.stl` | 80 mm | 100 mm |
| `output/pull_handle_125.stl` | 105 mm | 125 mm |
| `output/pull_handle_150.stl` | 130 mm | 150 mm |

Všechna mají hloubku 36 mm a šířku 16 mm.

- **Šrouby:** M4 s válcovou hlavou, vkládají se zepředu a hlava je zapuštěná,
  pod hlavou zůstává 8 mm materiálu. Pro zápustné šrouby nastav
  `head = "countersunk"` a `head_d = 8.6`.
- **Tisk:** naležato na boku, přesně jak je STL uložené, bez podpěr, doporučené
  4 stěny. Jediné převisy jsou krátké mosty (nejvýš asi 3 mm) ve stropě děr pro
  šrouby.
- **Sestavení:** model potřebuje
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Naklonuj ji
  vedle tohoto projektu a nadřazenou složku přidej do `OPENSCADPATH`.
  `render.ps1` vyrenderuje všechna tři STL.

Styl vychází z modelu „Classic Pull Handles With Finger Grips“ od BATTCAVE
(MakerWorld). Geometrie je tady namodelovaná od začátku; původní soubory součástí
repozitáře nejsou.

## AI Disclosure

This project was created with the help of Claude Code (Anthropic).
