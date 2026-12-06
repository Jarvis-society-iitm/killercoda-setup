# Challenge 3: Automate the Response

Final stretch. Everything you need was covered in **Pipes, Logging & Scripts** and
**Shell Variables, Links & Shortcuts**.

### 🎯 The Response Script
Write an executable script at:
```
/opt/vault/scripts/lockdown.sh
```
It must:
1. Read the attacker IP you saved in Challenge 2 (`/tmp/.attacker_ip`) into a variable.
2. Print **exactly one line** to standard output: `BLOCKED: <ip>` — with `<ip>` replaced by the
   real address, and nothing else printed.
3. Be executable, but **only by its own owner** — nobody else should be able to read, write, or
   run it.

### 🎯 A System-Wide Shortcut
Create a **symbolic link** named `lockdown` inside `/usr/local/bin/` that points at your script, so
that typing `lockdown` from any directory, as any path, runs it.

### 🎯 Make It Permanent
Export an environment variable named `VAULT_SECURED` with the value `yes` — and make sure it is
still set automatically in any **brand-new** terminal session, not just the current one.

---

### 🎉 Final Submission for XP
Once you verify this step, submit your complete challenge to record your achievement and XP on the
Jarvis Club leaderboard:
```bash
club-submit
```
