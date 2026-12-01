# Number Guessing Game (x86 Assembly)

A small guessing game written in x86 assembly (NASM syntax).

## What it does

The program picks a secret number and gives the player **7 tries** to guess it.
After each guess it says **Higher** or **Lower**. Guess right and it congratulates
you; run out of tries and it reveals the number.

## How it works

1. `ecx` holds the attempt counter, starting at 7.
2. The game loop reads a number, then compares it with the secret number:
   - `je` (jump if equal) → win
   - `jl` (jump if less) → too low, print "Higher"
   - `jg` (jump if greater) → too high, print "Lower"
3. Each wrong guess uses `dec ecx` to take away one try, then jumps back to the
   top of the loop.
4. When the counter hits 0, the loop jumps to the "out of tries" message and
   prints the secret number.

## Files

| File | What it is |
| --- | --- |
| `NumberGuessingGame.asm` | The whole game |

## Running it

The program uses the `io.inc` helper library, so the easiest way to run it is
in **SASM** (https://sasm.de/Plus.html):

1. Open SASM and paste the contents of `NumberGuessingGame.asm`.
2. Set the assembler to **NASM** and the project type to **Console**.
3. Press **Run**.
