# Task 2: Special Variables, Exit Status & Arithmetic (`calc.sh`)

### Tasks:

1. **Exit Status (`$?`) with `grep -q`**:
   `grep -q` stays silent and only sets `$?` (`0` = match, `1` = no match):
   ```bash
   grep -q root /etc/passwd
   echo $?
   grep -q nosuchuser /etc/passwd
   echo $?
   ```

2. **Missing Argument Guard (`greet.sh`)**:
   Create `/root/w5s1_lab/greet.sh`:
   ```bash
   cat << 'EOF' > /root/w5s1_lab/greet.sh
   #!/bin/bash
   if [ $# -eq 0 ]; then
       echo "Usage: $0 name"
       exit 1
   fi
   echo "Hello, $1"
   EOF
   chmod +x /root/w5s1_lab/greet.sh
   ./greet.sh
   ./greet.sh Sam | tee /root/w5s1_lab/greet_out.txt
   ```

3. **Mini Lab 1 — Integer Calculator (`calc.sh`)**:
   Create `/root/w5s1_lab/calc.sh` using `$1`, `$2`, and `$(( ... ))`:
   ```bash
   cat << 'EOF' > /root/w5s1_lab/calc.sh
   #!/bin/bash
   A=$1
   B=$2
   echo "Sum: $((A + B))"
   echo "Difference: $((A - B))"
   echo "Product: $((A * B))"
   EOF
   chmod +x /root/w5s1_lab/calc.sh
   ./calc.sh 10 5 | tee /root/w5s1_lab/calc_out.txt
   ```
   *Expected Output*: `Sum: 15`, `Difference: 5`, `Product: 50`.

Click **Check** when done!
