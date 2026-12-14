# Task 2: Arithmetic, `BEGIN`/`END` & Pattern Filtering

### Tasks:
1. **Floating-point math (10% raise)**:
   ```bash
   awk '{ print $1, "New Salary:", $3 * 1.10 }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/raises.txt
   ```
2. **`BEGIN` and `END` (Total & Average Salary)**:
   ```bash
   awk 'BEGIN { total = 0 } { total = total + $3 } END { print "Total:", total, "Avg:", total/NR }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/totals.txt
   ```
   *Expected Output*: `Total: 341000 Avg: 56833.3`.
3. **Regex (`~`), Logic (`&&`) & Range (`/Bob/,/Diana/`)**:
   ```bash
   awk '$2 ~ /Sales/ { print $1, $3 }' /root/w6s1_lab/employees.txt
   awk '/Bob/,/Diana/ { print $1 }' /root/w6s1_lab/employees.txt
   awk '$3 > 50000 && $4 > 3 { print $1 }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/senior_high.txt
   ```

Click **Check** when done!
