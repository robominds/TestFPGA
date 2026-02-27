# Tang Nano VHDL Starter

## Project layout

- `src/top.vhd`: top-level design
- `sim/top_tb.vhd`: simple simulation testbench
- `constraints/tang_nano_9k_template.cst`: 9K constraints template
- `constraints/tang_nano_20k_template.cst`: 20K constraints template
- `constraints/tang_nano_20k.cst`: ready-to-use Tang Nano 20K constraints (clk=4, btn/S1=88, led0=15)
- `constraints/tang_nano_20k.sdc`: Tang Nano 20K timing constraint (27 MHz input clock)
- `tang-nano-vhdl.gprj`: ready-to-open Gowin project file for Tang Nano 20K

## What this design does

- Uses `clk_i` as the system clock
- Synchronizes `btn_i` into the clock domain
- Blinks `led_o` while `btn_i` is asserted

## Use in Gowin IDE

1. Open `tang-nano-vhdl.gprj` in Gowin IDE.
2. If you want manual project creation instead, choose your exact device for your Tang Nano board and add `src/top.vhd`.
3. Copy the matching template from `constraints/` to a board-specific file and replace:
   - `<CLK_PIN>`
   - `<BTN_PIN>`
   - `<LED_PIN>`
   - For Tang Nano 20K, you can directly use `constraints/tang_nano_20k.cst`.
4. Add the finished `.cst` file to the project.
5. For Tang Nano 20K, also add `constraints/tang_nano_20k.sdc` to the project.
6. Set top module to `top`.
7. Run Synthesis -> Place & Route -> Generate Bitstream.
8. Program the board with Gowin Programmer.

## Notes

- Default generics assume a 27 MHz onboard oscillator.
- If your board clock differs, update `CLK_HZ` in `top.vhd` or via generic override.

## Development workflow

1. Open `tang-nano-vhdl.gprj` in Gowin IDE.
2. Edit RTL in `src/top.vhd`.
3. Run Synthesis -> Place & Route -> Generate Bitstream.
4. Program the generated `.fs` in Gowin Programmer (SRAM for quick test, Flash for power-on boot).
5. Commit and push updates:

   ```bash
   cd /Users/markcastelluccio/projects/TestFPGA
   git add -A
   git commit -m "Describe your hardware/RTL change"
   git push
   ```

6. Optional shortcuts from repo root:

   ```bash
   make open
   make status
   make push MSG="Describe your hardware/RTL change"
   ```
