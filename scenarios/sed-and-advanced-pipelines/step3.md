# Task 2: Line Deletion, Addresses & Safe In-Place (`-i.bak`)

### Tasks:
1. **Delete blank lines (`/^$/d`) and comments (`/^#/d`) chained with `-e`**:
   ```bash
   sed -e '/^$/d' -e '/^#/d' /root/w6s2_lab/notes.txt | tee /root/w6s2_lab/cleaned_notes.txt
   ```
2. **Safe In-Place Editing (`-i.bak` + `diff`)**:
   Copy `notes.txt` to `notes_edit.txt`, replace `the the` with `the` using `-i.bak`, and verify with `diff`:
   ```bash
   cp /root/w6s2_lab/notes.txt /root/w6s2_lab/notes_edit.txt
   sed -i.bak 's/the the/the/' /root/w6s2_lab/notes_edit.txt
   diff /root/w6s2_lab/notes_edit.txt.bak /root/w6s2_lab/notes_edit.txt || true
   ```

Click **Check** when done!
