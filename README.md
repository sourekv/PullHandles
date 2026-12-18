# PullHandles

[English](#english) | [Česky](#česky)

![Mounted handle / Namontované madlo](images/mounted.jpg)

## English

Parametric pull handle with finger grooves, modelled in OpenSCAD for FDM
printing.

Files are `output/pull_handle_<length>_screw<diameter>.stl`, rendered for 3.5 mm
wood screws (head 7 mm). Other sizes (4 or 5 mm): `.\render.ps1 -Screw 4,5`.

| Length | Screw spacing | Gap from the door | Depth | Finger grooves |
|---|---|---|---|---|
| 100 mm | 80 mm | 23 mm | 36 mm | 2, 18 mm apart |
| 125 mm | 105 mm | 27 mm | 40 mm | 4, 18 mm apart |
| 150 mm | 130 mm | 31 mm | 44 mm | 4, 21 mm apart |

All are 16 mm wide. Longer handles stand further from the door to suit a bigger
hand (parameters `gap` and `groove_pitch`).

- **Screws:** countersunk wood screws, inserted from the front and sunk into the
  handle. The screw goes about 10 mm through the handle, so for an 18 mm door
  use a 25 mm screw. For screws with a flat underside of the head set
  `countersunk = false` (`.\render.ps1 -Flat`, files end in `_flat`); then
  only 8 mm of the screw stays in the handle.
- **Printing:** lying on its side, exactly as the STL is saved, no supports,
  4 walls recommended. The only overhangs are short bridges (about 3 mm at
  most) on top of the screw holes.
- **Building:** the model needs
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Clone it next
  to this project and add the parent folder to `OPENSCADPATH`. `render.ps1`
  renders the STL files.

The style follows "Classic Pull Handles With Finger Grips" by BATTCAVE
(MakerWorld). The geometry here is modelled from scratch; the original files are
not part of this repository.

## Česky

Parametrické madlo s prohlubněmi pro prsty, namodelované v OpenSCADu pro FDM
tisk.

Soubory jsou `output/pull_handle_<délka>_screw<průměr>.stl`, vyrenderované pro
vrut 3,5 mm (hlava 7 mm). Jiné průměry (4 nebo 5 mm): `.\render.ps1 -Screw 4,5`.

| Délka | Rozteč vrutů | Odstup od dvířek | Hloubka | Prohlubně pro prsty |
|---|---|---|---|---|
| 100 mm | 80 mm | 23 mm | 36 mm | 2, po 18 mm |
| 125 mm | 105 mm | 27 mm | 40 mm | 4, po 18 mm |
| 150 mm | 130 mm | 31 mm | 44 mm | 4, po 21 mm |

Všechna mají šířku 16 mm. Delší madla stojí dál od dvířek, na větší ruku
(parametry `gap` a `groove_pitch`).

- **Vruty:** zápustné, vkládají se zepředu a hlava je zapuštěná v madle. Madlem
  prochází asi 10 mm vrutu, takže na dvířka 18 mm patří vrut dlouhý 25 mm. Pro
  vruty s rovnou hlavou zespodu nastav `countersunk = false`
  (`.\render.ps1 -Flat`, soubory končí na `_flat`); v madle pak zůstane
  jen 8 mm vrutu.
- **Tisk:** naležato na boku, přesně jak je STL uložené, bez podpěr, doporučené
  4 stěny. Jediné převisy jsou krátké mosty (nejvýš asi 3 mm) ve stropě děr pro
  šrouby.
- **Sestavení:** model potřebuje
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Naklonuj ji
  vedle tohoto projektu a nadřazenou složku přidej do `OPENSCADPATH`.
  `render.ps1` vyrenderuje STL.

Styl vychází z modelu „Classic Pull Handles With Finger Grips“ od BATTCAVE
(MakerWorld). Geometrie je tady namodelovaná od začátku; původní soubory součástí
repozitáře nejsou.

## License

CC BY-NC-SA 4.0 (Creative Commons Attribution-NonCommercial-ShareAlike), see
`LICENSE`. Versions up to commit 9cf744e were released under the MIT License.

CC BY-NC-SA 4.0 (Creative Commons Uveďte původ-Neužívejte komerčně-Zachovejte
licenci), viz `LICENSE`. Verze do commitu 9cf744e vyšly pod licencí MIT.

## AI Disclosure

Tento projekt vznikl s pomocí Claude Code (Anthropic).

This project was created with the help of Claude Code (Anthropic).
