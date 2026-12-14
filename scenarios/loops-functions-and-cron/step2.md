# Task 1: `for` Loops, `while` Countdown & `break`/`continue`

Move into `/root/w5s2_lab`:
```bash
cd /root/w5s2_lab
```

### Tasks:

1. **Practice — `for` Loop Over `*.log` Files**:
   Create three test files and loop over them (quoting `"$f"`):
   ```bash
   touch a.log b.log c.log
   cat << 'EOF' > /root/w5s2_lab/logs.sh
   #!/bin/bash
   for f in *.log; do
       echo "Processing $f"
   done
   EOF
   chmod +x /root/w5s2_lab/logs.sh
   ./logs.sh | tee /root/w5s2_lab/logs_out.txt
   ```

2. **Practice — `while` Countdown**:
   Create `/root/w5s2_lab/countdown.sh` counting from `10` down to `1`:
   ```bash
   cat << 'EOF' > /root/w5s2_lab/countdown.sh
   #!/bin/bash
   x=10
   while [[ $x -gt 0 ]]; do
       echo "T-minus $x"
       x=$(( x - 1 ))
   done
   EOF
   chmod +x /root/w5s2_lab/countdown.sh
   ./countdown.sh | tee /root/w5s2_lab/countdown_out.txt
   ```

3. **Mini Lab 1 — Process, Skip (`continue`), and Stop (`break`)**:
   Loop over `{1..10}`: skip `3` with `continue`, stop at `8` with `break`, and print `Number: $i`:
   ```bash
   cat << 'EOF' > /root/w5s2_lab/skip_stop.sh
   #!/bin/bash
   for i in {1..10}; do
       if [[ $i -eq 3 ]]; then continue; fi
       if [[ $i -eq 8 ]]; then break; fi
       echo "Number: $i"
   done
   EOF
   chmod +x /root/w5s2_lab/skip_stop.sh
   ./skip_stop.sh | tee /root/w5s2_lab/skip_stop_out.txt
   ```
   *Expected Output*: `Number: 1, 2, 4, 5, 6, 7`.

Click **Check** when done!
