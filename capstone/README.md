# Nand to Tetris - Capstone (Make the Computer Draw a Box)

**Mohd Hammaz | Roll no. 2501010264  ->  K = 64**

| Item | Value |
|---|---|
| Box start row | 64 (rows 64-83, 20 rows tall) |
| Box width | 16 x ((64 mod 4) + 1) = 16 pixels (1 word), left edge |
| First screen address | 16384 + 32*64 = 18432 |
| Extra assembler feature (64 mod 3 = 1) | Error messages with line numbers |

## Files
- `CPU.hdl`, `Memory.hdl`, `Computer.hdl` - Part A
- `assembler.py` - Part B (two-pass Hack assembler)
- `Box.asm`, `Box.hack` - Part C
- `Add`, `Max`, `Rect`, `Pong` (.asm / .hack) - assembler tests
- `ErrorTest.asm` - wrong program to show the error messages
- `*.png` - test screenshots

## Run
