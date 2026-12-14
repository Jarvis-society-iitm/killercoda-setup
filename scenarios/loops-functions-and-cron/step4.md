# Task 3: Custom Commands in `~/bin` & `$PATH` (`filechecker`)

Turn a script into a native command you can run from **any** directory without `./` or `.sh`!

### Tasks:

1. **Create `~/bin` and Back Up `~/.bashrc`**:
   ```bash
   mkdir -p ~/bin
   cp ~/.bashrc ~/.bashrc.bak
   ```

2. **Create `~/bin/filechecker` (no `.sh`)**:
   ```bash
   cat << 'EOF' > ~/bin/filechecker
   #!/bin/bash
   if [[ $# -eq 0 ]]; then
       echo "Usage: $0 <directory>"
       exit 1
   fi

   check_files() {
       local dir="$1"
       echo "Checking files in $dir..."
       for item in "$dir"/*; do
           if [[ -f "$item" && -r "$item" ]]; then
               echo "File: $(basename "$item") - OK"
           fi
       done
       echo "Done."
   }

   check_files "$1"
   EOF
   chmod +x ~/bin/filechecker
   ```

3. **Add `~/bin` to `$PATH`, Reload `~/.bashrc`, and Verify**:
   ```bash
   echo 'export PATH="$PATH:$HOME/bin"' >> ~/.bashrc
   source ~/.bashrc
   which filechecker
   type filechecker
   ```

4. **Run `filechecker` from `/tmp`**:
   ```bash
   cd /tmp
   filechecker /tmp | tee /root/w5s2_lab/filechecker_out.txt
   ```
   *Expected Output*: `Checking files in /tmp...`, `File: temp_data.txt - OK`, `File: report_draft.log - OK`, `Done.`

Click **Check** when done!
