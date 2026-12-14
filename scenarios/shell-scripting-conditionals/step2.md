# Task 1: Variables, Curly Braces, Quoting & Command Substitution

Move into `/root/w5s1_lab`:
```bash
cd /root/w5s1_lab
```

### Tasks:

1. **Curly Braces Demo**:
   See why `${FRUIT}s` is needed when text immediately follows a variable:
   ```bash
   FRUIT="apple"
   echo "$FRUITs"
   echo "${FRUIT}s"
   ```
   Notice the first line is empty (Bash looks for `FRUITs`), while the second prints `apples`!

2. **Quoting Pitfall Demo (`$file` vs `"$file"`)**:
   Run `touch $file` *without* quotes first:
   ```bash
   file="my notes.txt"
   touch $file
   ls
   ```
   Two files (`my` and `notes.txt`) were created! Clean them up and re-run *with* double quotes:
   ```bash
   rm my notes.txt
   touch "$file"
   ls
   ```
   Now only one file, `my notes.txt`, exists!

3. **Command Substitution (`$(...)`)**:
   Create `/root/w5s1_lab/sys_info.sh`:
   ```bash
   cat << 'EOF' > /root/w5s1_lab/sys_info.sh
   #!/bin/bash
   TODAY=$(date +%F)
   USER_NAME=$(whoami)
   echo "Today is $TODAY - User: $USER_NAME"
   EOF
   chmod +x /root/w5s1_lab/sys_info.sh
   ./sys_info.sh | tee /root/w5s1_lab/sys_info.txt
   ```

Click **Check** when done!
