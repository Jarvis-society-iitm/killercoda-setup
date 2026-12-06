# Challenge 1: Lock Down the Vault

A security audit just flagged `/opt/vault`. Everything inside is currently misconfigured. No
commands are given — figure out which tools and syntax to use. Everything you need was covered in
the **Packages & Permissions** and **Ownership & Environment** sessions.

### 🎯 Required End State

1. **`/opt/vault/keys/master.key`** must be readable and writable **only by its owner (`root`)** —
   nobody else (not even the owning group) should be able to read or write it.

2. **`/opt/vault/restricted/payroll.csv`** must be:
   - Owned by user `student`, group `ops`.
   - Permissions: the owner can read and write it, the group can only read it, and everyone else
     has no access at all.

3. **The `/opt/vault/restricted` directory itself** must be:
   - Owned by user `student`, group `ops`.
   - Permissions: only the owner and the group may enter and list it — the rest of the world must
     be locked out entirely.

4. **`/opt/vault/public/notice.txt`** must be left exactly as it is — it's meant to stay readable
   by everyone, and its contents must not change.

Click **Check** once the vault is locked down.
