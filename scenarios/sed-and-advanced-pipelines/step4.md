# Task 3: Advanced Log Bandwidth Pipeline (`grep` + `awk` + `sort` + `sed`)

Inspect `/root/w6s2_lab/server.log` and build the 3-stage bandwidth report pipeline:
```bash
cat /root/w6s2_lab/server.log
```

Run the full assembly-line pipeline (filtering `200`, summing bytes per page in `awk`, sorting highest-first with `sort -nr -k2`, and formatting with `sed -E`):
```bash
grep ' 200 ' /root/w6s2_lab/server.log \
  | awk '{ print $4, $6 }' \
  | awk '{ sum[$1] += $2 } END { for (page in sum) print page, sum[page] }' \
  | sort -nr -k2 \
  | sed -E -e 's|^/||' -e 's/(.*) (.*)/\1 page used \2 bytes/' \
  | tee /root/w6s2_lab/final_report.txt
```
*Expected Output*:
```text
index.html page used 3072 bytes
about.html page used 1024 bytes
```

Click **Check** when done!
