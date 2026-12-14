# Task 3: `[[ ]]` Conditionals & `case` Dispatcher (`dispatcher.sh`)

### Tasks:

1. **`[[ ]]` Pattern & Regex Matching (`check_user.sh`)**:
   In Bash, `[[ ]]` supports wildcard `==`, regex `=~`, and `&&` inside one block:
   ```bash
   cat << 'EOF' > /root/w5s1_lab/check_user.sh
   #!/bin/bash
   NAME="Alice"
   AGE="42"
   if [[ $NAME == A* ]]; then echo "Name starts with A"; fi
   if [[ $AGE =~ ^[0-9]+$ ]]; then echo "Age is a number"; fi
   if [[ -n $NAME && $AGE -gt 18 ]]; then echo "Adult with a name"; fi
   EOF
   chmod +x /root/w5s1_lab/check_user.sh
   ./check_user.sh | tee /root/w5s1_lab/check_out.txt
   ```

2. **Mini Lab 2 — Command Dispatcher (`dispatcher.sh`)**:
   Combine `if [ $# -eq 0 ]` with `case "$1" in ... esac`:
   ```bash
   cat << 'EOF' > /root/w5s1_lab/dispatcher.sh
   #!/bin/bash
   if [ $# -eq 0 ]; then
       echo "Usage: $0 backup|update"
       exit 1
   fi
   case "$1" in
       backup) echo "Running backup..." ;;
       update) echo "Running system update..." ;;
       *)      echo "Error: Unknown command. Use backup or update." ;;
   esac
   EOF
   chmod +x /root/w5s1_lab/dispatcher.sh
   ./dispatcher.sh format
   ./dispatcher.sh update | tee /root/w5s1_lab/dispatch_out.txt
   ```

Click **Check** when done!
