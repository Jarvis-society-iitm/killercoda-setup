# Task 1: `sed` Substitution, Delimiters & Capture Groups

Move into `/root/w6s2_lab` and inspect `notes.txt`:
```bash
cd /root/w6s2_lab
nl -ba notes.txt
```

### Tasks:
1. **First match vs. Global (`g`)**:
   ```bash
   sed 's/is/WAS/' notes.txt
   sed 's/is/WAS/g' /root/w6s2_lab/notes.txt | tee /root/w6s2_lab/global_sub.txt
   ```
2. **Custom delimiter `|` for paths**:
   ```bash
   sed 's|/var/log|/opt/log|' /root/w6s2_lab/notes.txt | tee /root/w6s2_lab/path_sub.txt
   ```
3. **`&` matched text & `-E` capture groups (`\1`, `\2`)**:
   ```bash
   sed 's/[0-9][0-9][0-9]/[&]/' notes.txt
   sed -E 's/(Error code) (404)/\2 is the \1/' /root/w6s2_lab/notes.txt | tee /root/w6s2_lab/capture_out.txt
   ```

Click **Check** when done!
