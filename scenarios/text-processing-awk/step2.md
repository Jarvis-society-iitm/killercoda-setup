# Task 1: AWK Fields, Separators (`-F`, `OFS`) & Custom Output

Move into `/root/w6s1_lab` and inspect `employees.txt`:
```bash
cd /root/w6s1_lab
cat employees.txt
```

### Tasks:
1. **Built-in variables (`NR`, `$1`, `$NF`)**:
   ```bash
   awk '{ print NR, $1, $NF }' employees.txt
   ```
2. **Custom input separator (`-F','`) on `sales.csv`**:
   ```bash
   awk -F',' '{ print $1 }' /root/w6s1_lab/sales.csv | tee /root/w6s1_lab/csv_col1.txt
   ```
3. **Changing Output Field Separator (`OFS=","`)**:
   ```bash
   awk 'BEGIN { OFS="," } { print $1, $2 }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/dept_csv.txt
   ```

Click **Check** when done!
