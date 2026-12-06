# Challenge 2: Trace the Intrusion

Two separate leads need to be chased down. Everything you need was covered in **Search, Find, and
Filter** and **Pipes, Logging & Scripts**.

### 🎯 Lead 1 — The Brute-Force Source
`/var/log/auth-week.log` contains a mix of normal SSH logins and failed attempts from several IP
addresses, shuffled together. **One IP address** has made noticeably more failed login attempts
than every other IP in the file. Identify that IP address and save **only the IP address itself**
(no other text, no extra blank lines) into:
```
/tmp/.attacker_ip
```

### 🎯 Lead 2 — The Hidden Flag
Somewhere underneath `/srv` — nested several directories deep, possibly inside a hidden folder —
there is exactly one file named `flag.txt`. Locate it without guessing the path, and copy its
contents, completely unmodified, into:
```
/tmp/.found_flag
```

Click **Check** once both files are in place.
