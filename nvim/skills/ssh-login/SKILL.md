---
name: ssh-login
description: Log in to, or copy files to, FDC vehicles, benches, ADCU, T-box, Raspberry Pi and other devices over SSH using the credentials recorded from fish history. Probes the network first, identifies the FDC account with resolvectl, and confirms the target's code name with the user before connecting. Use whenever the user asks to ssh, scp, rsync, or log in to a car, bench, FDC, ADCU, T-box, pi, or a code name such as "d21m car45" or "ape bench".
---

# ssh-login

Credentials live in `hosts.md` beside this file. It is git-ignored because the
dotfiles repo has a GitHub remote: never copy its contents anywhere else.

Columns: 代號 (the `# comment` from history), 帳號, 主機, 密碼, sudo, 次數, 最後使用.

Keep secrets out of the conversation. Never `cat` the file or print the password
columns; list rows with the mask below and load passwords through `SSHPASS`.

```bash
cd ~/.config/nvim/skills/ssh-login
# Find rows by code name, account or host, with secrets hidden
grep -F -- 'car45' hosts.md | sed -E 's/^((\|[^|]*){3}\|) *[^ |][^|]*\|/\1 pw:yes |/' | cut -d'|' -f2-5,7,8
```

<!-- Skill arguments replace dollar-digit tokens in this file, so commands here must not use awk field variables. -->

## 1. Probe the network

Find the target's subnet, then check that its profile is active and the host answers:

| 網段 | NetworkManager profile | 用途 |
|---|---|---|
| 169.254.200.0/24 | `obd2-gen2` | FDC gen2 |
| 192.168.200.0/24 | `obd2-gen1` | FDC gen1 |
| 192.168.225.0/24 | `5g tbox`, `pfe0` | ADCU / T-box |
| 192.168.45.0/24 | `pi` | Raspberry Pi (shared) |
| 192.168.46.0/24 | Wi-Fi `FVT-*` | 5G T-box (`root@192.168.46.1`), a separate ECU from the FDC |

Other subnets, such as Wi-Fi hotspots, have no fixed profile: rely on `ip route get`.

```bash
nmcli -t -f NAME,DEVICE connection show --active
ip -br addr
ip route get <host>
ping -c1 -W2 <host>
```

If the profile is inactive or the host does not answer, stop and tell the user.
Ask before running `nmcli connection up`, since it can drop the current link.

## 2. Identify the FDC account

For an FDC address, ask the device who it is over the wired interface from
`ip route get`. The returned name is the account:

```bash
resolvectl query -i enp0s31f6 169.254.200.1
```

Do not trust an answer whose `link:` is Wi-Fi: that link goes to the 5G T-box,
which is a different ECU from the FDC.

Look that account up in `hosts.md`. If the query fails, fall back to the rows
matching the user's code name, and do not guess between several accounts.

## 3. Confirm with the user

Before any connection, use AskUserQuestion to show the 代號, 帳號 and 主機 and
get a confirmation. Show every 代號 when a row has several. This matters because
the same IP is a different vehicle depending on what is plugged in: the wrong
target may be a car someone else is testing.

If the account is not in the table or has no password, ask the user for it. Do
not try passwords from other rows. A row with no password may use an SSH key, so
try plain `ssh` once.

## 4. Connect

Load the password from the exact account and host row:

```bash
cd ~/.config/nvim/skills/ssh-login
export SSHPASS=$(grep -F -- '| <帳號> | <主機> |' hosts.md | head -1 | cut -d'|' -f5 | sed 's/^ //; s/ $//')
sshpass -e ssh <帳號>@<主機> '<command>'
```

For `scp` or `rsync`, use the same `sshpass -e` prefix. Upload to `/massdata/reg`
on FDCs.

Vehicles share IPs, so their host keys collide. On private addresses only, add
`-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null`. Keep host key
checks on for public addresses.

Commands run non-interactively here. If the user wants an interactive shell, tell
them to run the login themselves with the `!` prefix.

Root commands on a row with a sudo value get it on stdin, loaded into `SUDOPASS`
the same way with `cut -d'|' -f6`: `echo "$SUDOPASS" | sshpass -e ssh -tt <帳號>@<主機> 'sudo -S <command>'`.

## New accounts

The table is a snapshot of fish history. For an account missing from it, check
for newer use with `grep -c '<帳號>' ~/.local/share/fish/fish_history`, and add a
row once the user confirms it.
