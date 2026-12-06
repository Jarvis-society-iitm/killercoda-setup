# Challenge 2: Trace the Intrusion

Two separate leads need to be chased down. Everything you need was covered in **Search, Find, and
Filter** and **Pipes, Logging & Scripts**.

### 🎯 Lead 1 — The Brute-Force Source
`/var/log/auth-week.log` contains a mix of normal SSH logins and failed attempts from several IP
addresses, shuffled together. **One IP address** has made noticeably more failed login attempts
than every other IP in the file. Identify that IP address and save **only the IP address itself**
(no other text, no extra blank lines) into:
