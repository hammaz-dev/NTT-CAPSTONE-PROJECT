# Nand to Tetris - Capstone (Make the Computer Draw a Box)

**Roll no. ending in 64  ->  K = 64**

| Item | Value |
|---|---|
| Box start row | 52 (rows 52-71, 20 rows tall) |
| Box width | 16 x ((52 mod 4) + 1) = 16 pixels (1 word), left edge |
| First screen address | 16384 + 32*52 = 18048 |
| Extra assembler feature (52 mod 3 = 1) | Error messages with line numbers |

## Files
- `CPU.hdl`, `Memory.hdl`, `Computer.hdl` - Part A
- `assembler.py` - Part B (two-pass Hack assembler)
- `Box.asm`, `Box.hack` - Part C
- `Add`, `Max`, `Rect`, `Pong` (.asm / .hack) - assembler tests
- `ErrorTest.asm` - wrong program to show the error messages
- `*.png` - test screenshots

## Run
```
python assembler.py Box.asm          # creates Box.hack
python assembler.py ErrorTest.asm    # prints "Line N: invalid instruction ..."
```
