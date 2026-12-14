# Task 3: `printf`, Associative Arrays & `-v` Variables

### Tasks:
1. **Formatted Report with `printf` (don't forget `\n`!)**:
   ```bash
   awk 'BEGIN { printf "%-10s %8s\n", "NAME", "SALARY" } { printf "%-10s %8.2f\n", $1, $3 }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/formatted_report.txt
   ```
2. **Associative Array (Total Salary by Department) + `sort`**:
   ```bash
   awk '{ sum[$2] += $3 } END { for (d in sum) print d, sum[d] }' /root/w6s1_lab/employees.txt | sort | tee /root/w6s1_lab/dept_totals.txt
   ```
3. **Pass a Shell Variable Safely with `-v`**:
   ```bash
   awk -v target="Sales" '$2 == target { print $1, $3 }' /root/w6s1_lab/employees.txt | tee /root/w6s1_lab/sales_only.txt
   ```

Click **Check** when done!
