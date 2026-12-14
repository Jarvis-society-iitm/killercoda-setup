# Week 5 • Session I: Variables, Conditionals & `case`

Welcome to the **Jarvis Linux & Systems Club** interactive laboratory for **Week 5 Session I**!

### Scenario Overview
In this lab, you will write functional Bash scripts that handle input safely, perform integer math, and make decisions:

1. **Variables, Curly Braces & Quoting**:
   - See firsthand why unquoted `"$VAR"` causes word splitting on filenames with spaces.
   - Use `${VAR}text` braces and `$(command)` command substitution.
2. **Special Variables, Exit Status & Arithmetic**:
   - Inspect `$0`, `$1`, `$#`, and `$?` (with `grep -q`).
   - Build `calc.sh` using `$(( ... ))` integer math.
3. **Conditionals, `[[ ]]` & `case` Statements**:
   - Compare `[ ]` vs. `[[ ]]` (wildcard `==` and regex `=~`).
   - Build `dispatcher.sh` combining `if [ $# -eq 0 ]` with `case ... esac`.

---

### Verification:
Follow each step in `/root/w5s1_lab`, observe the output in your terminal, click **Check**, and submit with `club-submit`!
