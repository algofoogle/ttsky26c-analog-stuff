![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# ttsky26c Analog Stuff: Assorted analog in 1 tile

This project puts some sky130 custom layout analog stuff into a 1x1 Tiny Tapeout tile.

It uses the regular 1x1 digital-only template (i.e. no analog pins, only the usual TT digital IO pins) and standard VDPWR 1.8V supply.

- [Read the documentation for project](docs/info.md)

## Creating the analog layout

The script [`magic/make_1x1_tile_mag.sh`](./magic/make_1x1_tile_mag.sh) generated `tt_um_algofoogle_ttsky26c_analog.mag` from the `tt_block_1x1_pg.def` template (original [here](https://github.com/TinyTapeout/tt-support-tools/blob/main/tech/sky130A/def/tt_block_1x1_pg.def)).

Actual GDS files where created by running:

```bash
cd magic
make update_gds
```


## What is Tiny Tapeout?

Tiny Tapeout is an educational project that aims to make it easier and cheaper than ever to get your digital and analog designs manufactured on a real chip.

To learn more and get started, visit https://tinytapeout.com.

## Resources

- [FAQ](https://tinytapeout.com/faq/)
- [Digital design lessons](https://tinytapeout.com/digital_design/)
- [Learn how semiconductors work](https://tinytapeout.com/siliwiz/)
- [Join the community](https://tinytapeout.com/discord)
- [Build your design locally](https://www.tinytapeout.com/guides/local-hardening/)
