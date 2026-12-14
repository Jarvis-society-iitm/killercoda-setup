# Task 2: Functions, `local` Variables, `return` vs `echo`

### Tasks:

1. **Returning Exit Status (`return` + `$?`)**:
   Create `/root/w5s2_lab/is_dir.sh` to test `return` vs `$?`:
   ```bash
   cat << 'EOF' > /root/w5s2_lab/is_dir.sh
   #!/bin/bash
   is_dir() {
       [[ -d "$1" ]] && return 0
       return 1
   }
   is_dir /tmp
   echo "Status: $?"
   EOF
   chmod +x /root/w5s2_lab/is_dir.sh
   ./is_dir.sh | tee /root/w5s2_lab/is_dir_out.txt
   ```
   *Expected Output*: `Status: 0`.

2. **Mini Lab 2 — Functions Inside a Loop (`check_even`)**:
   Write `check_even` using `local` and `$(( num % 2 ))`, then call it in a `for` loop from `1` to `3`:
   ```bash
   cat << 'EOF' > /root/w5s2_lab/even_odd.sh
   #!/bin/bash
   check_even() {
       local num="$1"
       if [[ $(( num % 2 )) -eq 0 ]]; then
           echo "$num is Even"
       else
           echo "$num is Odd"
       fi
   }
   for n in 1 2 3; do
       check_even "$n"
   done
   EOF
   chmod +x /root/w5s2_lab/even_odd.sh
   ./even_odd.sh | tee /root/w5s2_lab/even_odd_out.txt
   ```
   *Expected Output*: `1 is Odd`, `2 is Even`, `3 is Odd`.

Click **Check** when done!
