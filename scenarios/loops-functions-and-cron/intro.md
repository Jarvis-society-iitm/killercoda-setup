# Week 5 • Session II: Loops, Functions & Custom Commands

Welcome to the **Jarvis Linux & Systems Club** interactive laboratory for **Week 5 Session II**!

### Scenario Overview
In this lab, you will automate repetitive work with loops, organize reusable code into functions, and turn scripts into system-wide commands:

1. **Loops & Flow Control**:
   - Iterate over `*.log` files with `for` (quoting `"$f"`).
   - Build a `while` countdown (`T-minus 10` .. `1`).
   - Control loop execution with `continue` and `break`.
2. **Functions**:
   - Define functions with `local` variables, `return` (`$?`) vs `echo` + `$(...)`, and call `check_even` inside a `for` loop.
3. **Custom Commands in `~/bin` & `$PATH`**:
   - Back up `~/.bashrc`, add `$HOME/bin` to `$PATH`, build `~/bin/filechecker`, verify with `which` and `type`, and run it from `/tmp`.

---

### Verification:
Follow each step in `/root/w5s2_lab`, observe every command's output in your terminal, click **Check**, and submit with `club-submit`!
