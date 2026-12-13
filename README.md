```
                                ----      -
                            ----****------;---
                       -----******************--- --
                   ----******###****************||;;------
               ----****________######******_____ _____;;;;-----
             --****____        ____________           _____;;;;---
          ---****__                                        ___;;;;---
        --*****__                                             \;;;;;;--
       /***##__                                                |:::::;;\
      /**###/                               -------------------***##:::;--
    --***##|      ---------------        ---***********************####::;\
  /-****####------;;;;;;;;;;;;;;;--------****************************###:::\
  /*****###;;;;:::::::::::::::::;;;;;;;;***********_________**********###:::\
 /***########::::::__:::::______:::;;;;;;;;*##**___         __**###****####:|
 |***########:::::|  |###|      |::::::;;;;;;#*/              |*####**##*###|
 |**###############--#####--   /*###::::::;;;;|        -------;;;;;######*##|
 |*##########_###########***---***####:::::::::--------;;;;;;;;;;;;;;;:#####|
 \*####**###| |#______**###*********###__:::_:#::;;;;;;:::::::::::;;;::;;##*|
  \####****##-#|      |**##***********/  ___ |::::::::::::::::::::::::::;;;;/
  |#####********\    /***#***##*####*/     --::::::::::::::___::::_:::::;;;/
  |######********----******#########*\   --:::::::::::::::|   ____ |:::::;|
  |::::::##**************##########***---__:::::::_::::::::----  --#::::::;\
  /::::::##############*##_____#####***#|  |#::#__ __#::::::###--#####::::;;\
 /:::::::##_____#####_____     \#########--###*/     \#*###_###########:::::|
 |::::::::|     |###/          /#############**\      |**#| |#########::::::|
 \;::::::::-----::::\        --##_########******------*****-##########::::::|
  \;:::::::::::::::::--------::#| |#######*******************########:::::::/
  \_::::####:::::::::::::::::::::-##_____#*#####**************#____#:::::::/
    \########:__:::::::::::::::#____     ____####*#******##____    |::::::_/
     __######|  ________________             ______________       /::::::/
       \####**\                                                 --;::::__
        __##***\                                              --;;:::__
          ___***----                                        --;::::__
             __*****--                  ---              ---;;;:___
               ____***-------    -------;;;-------   ----;;:____
                   _____*****----;;:::;;;;;;;;;;;;---;;;;___
                        _______;;:::::::::;;;;;;;;;;_____
                               _____________________

```

# auryn

> Two serpents, one light and one dark, each with its teeth in the
> other's tail. Nobody is quite sure which one started it. Nobody ever
> is. That's how you know it's a religion.

Bastian first sees AURYN on the cover of a book he steals from a
bookshop, which tells you most of what you need to know about books.
Engraved on the back of the amulet: DO WHAT YOU WISH. A Crowleyan will
tell you that's a watered-down "do what thou wilt", and that the whole of
the Law lives in the difference. A Discordian will tell you both are
true, both are false, and the amulet is a fnord. A German will tell you
Michael Ende wrote "Tu, was du willst" and would you please stop. All
three are right. Maybe. The universe contains a maybe, and it is usually
hiding in the man page.

Bastian gives the Childlike Empress her new name, Moon Child, and she
hands him AURYN and all of Fantastica to wish into. This is that, for
laptops. auryn takes a freshly booted Arch ISO and leaves behind a
[moonchild](https://github.com/tslight/moonchild) desktop and nothing
else. The Nothing is a feature. The Nothing has always been a feature.
They just never put it in the release notes.

It is one bash script: the only language that runs everywhere and is
nobody's idea of a good time. It does not tangle, compile, template,
containerise, orchestrate or believe in anything. It copies files and
runs pacman. Convictions make convicts. Shell scripts make computers. The
Illuminati, if they exist (they do, and they don't), use Gentoo.

## Invocation

Boot the Arch ISO under UEFI. No cable? Get online the way the ISO tells
you to. auryn carries every wifi network you join here into the new
system, so this is the last time you type that password:

```sh
iwctl station wlan0 connect <network>
```

Then:

```sh
curl -L https://github.com/tslight/auryn/archive/main.tar.gz | tar xz
auryn-main/auryn
```

auryn asks four questions: a disk, a hostname, a username and a
password. Add the one it doesn't ask, because you already answered it
with iwctl, and that makes five. The Law of Fives holds, as it always
does once you go looking for it, which is the whole trick of the Law of
Fives. Then it gets on with it. Pull the stick, reboot, type the
password once (for the disk), and you're in.

One password does everything: the disk, you, and root. Every man, woman
and child is root on their own laptop, which makes every one of you a
pope. Act accordingly. Excommunicate freely.

### The disk question

The only question that can really hurt you, so auryn is paranoid about
it, which is the correct amount of paranoid. It only offers disks it
could safely take, and says why it skipped the rest:

```
:: disk (everything on it will be destroyed)
  not /dev/sda: the Arch ISO is on it
  not /dev/mmcblk0: 2G is too small
1) /dev/nvme0n1  476.9G nvme   SAMSUNG MZVL2512HCJQ-00BL7
#?
```

Never offered:

- the stick the ISO booted from, even after `copytoram` has unmounted it
  (it's recognised by the ISO's own UUID, not by where it's mounted)
- anything mounted, swapped to, or holding an open LUKS, LVM or RAID
  volume
- anything read-only, or smaller than 16G

Pick one and it shows you what's on it now (partitions, filesystems,
labels: that NTFS partition called "Windows" is a hint), then makes you
type the disk's full path before it touches anything. None of which
defends against typing the name of the wrong disk with total confidence.
Nothing does. Only the madman is absolutely sure.

### Knobs

Set them in the environment before running it. All optional.

| variable         | default                      | what                                                                                         |
|------------------|------------------------------|----------------------------------------------------------------------------------------------|
| `SWAP`           | `4G`                         | the swapfile's size                                                                          |
| `KERNEL_ARGS`    |                              | extra kernel command line, e.g. `console=ttyS0`                                              |
| `PKGCACHE`       |                              | a package cache to read and fill, e.g. on a usb stick, so the next machine downloads nothing |
| `MOONCHILD`      | github.com/tslight/moonchild | where moonchild's source lives                                                               |
| `MOONCHILD_REPO` | its releases                 | where its signed pacman repo lives                                                           |

## What you get

What follows is the map. The map is not the territory, but it was drawn
by someone who checked the territory in a VM, which is more than most
maps can say.

**Disk and boot**

- GPT: a 1G ESP, then LUKS2 (argon2id) with ext4 inside, mounted noatime
- systemd-boot and two unified kernel images: linux-lts, and a fallback
  with every module. The menu stays hidden unless you hold space.
- a systemd initramfs that finds root by its partition type and unlocks
  it, so the kernel command line has no `root=` and no `cryptdevice=`
- TRIM all the way down: discards allowed in the LUKS2 header, a weekly
  fstrim, and freed swap trimmed as it goes

**Login**

- no display manager: tty1 logs you in by itself, once per boot, and
  `.bash_profile` starts moonchild (see [Logging in, and out](#logging-in-and-out))
- sudo through wheel, and 5 wrong passwords before faillock locks you
  out for 10 minutes, not 3
- polkit, so the desktop may ask logind to switch consoles, suspend and
  power off. Without it logind refuses all three, and swayidle's
  suspend never happens

**Network**

- iwd, systemd-networkd and resolved; every wifi network the ISO joined,
  remembered
- nothing listening: no LLMNR, no mDNS. Paranoia is just knowing all the
  facts.
- wifi allowed every channel and all the power its country permits: the
  regulatory domain follows the timezone (Europe/London → GB)

**Memory and speed**

- zram, a swapfile and MGLRU, so a 4G machine survives a browser
- systemd-oomd for when it doesn't: moonchild starts every app in a
  scope of its own, and after 10s of thrashing oomd kills the app causing
  it. Only apps: the compositor, the locker and the rest of the session
  are out of its reach. It's systemd's own, so there's nothing extra to
  install. You lose a browser, not the session. Death comes to us all,
  but it should at least come to the right process.
- some of CachyOS's tuning, on Arch's own kernel: full preemption, writes
  flushed sooner and in smaller batches (and capped for usb sticks and sd
  cards), file metadata cached longer, a 10s stop timeout so shutdown
  never hangs, and huge pages only on request on machines under 8GB
- intel CPUs clock up the moment a task wakes from I/O (`hwp_dynamic_boost`)
- makepkg builds on every core, not two
- ssh notices a dead connection within a minute, instead of sitting
  there like a man waiting for a bus that was cancelled in 1987
- a 100M journal, coredumps cleared after 3 days, no watchdogs, and
  paccache trimming the package cache
- every magic SysRq key: hold alt+sysrq and type r, e, i, s, u, b
  ("Reboot Even If System Utterly Broken") to bring a hung machine down
  without hurting the disk

**Hardware**

auryn installs only what the hardware in front of it needs:

- microcode for the CPU
- firmware for the vendors actually on the PCI and USB buses (all of
  linux-firmware if none is recognised)
- intel va-api for video decoding, sof-firmware for modern laptop audio,
  broadcom-wl for the wifi Apple loved
- bluez when there's bluetooth
- on laptops: tlp and thermald on intel (no thermald on ThinkPads whose
  firmware manages thermals itself, where thermald just quits);
  power-profiles-daemon on amd
  (where tlp fights amd-pstate), switching to power-saver off the mains.
  Batteries are held at 75-80% wherever the firmware allows it
  (ThinkPads do).
- on ThinkPads: fwupd for Lenovo's firmware updates, and the realtek card
  reader that stalls boot told to stop it
- on the MacBooks (Pro 15" `MacBookPro11,4`, Air 11" `MacBookAir6,1`):
  tlp tuned for that model, from [`machines/`](machines)
- the power key suspends, and only powers off when held. moonchild, like
  any small compositor, doesn't intercept the key the way GNOME does,
  and on a MacBook it sits next to Delete

A usb wifi dongle plugged in later may need its `linux-firmware-<vendor>`
installed by hand. The machine can't divine what isn't there yet. Nobody
can, though several religions have tried.

**You**

- emacs, librewolf and the terminal tools in [`packages`](packages)
- your dotfiles from first boot: bash, readline, git, emacs (and
  eshell), foot, nvim, tmux, yazi, gtk, and librewolf's prefs
- librewolf locked down by policy, and the default browser for xdg-open
  and emacs alike
- British by default: en_GB, a uk keymap, Europe/London. Change
  [`rootfs/etc/locale.conf`](rootfs/etc/locale.conf),
  [`vconsole.conf`](rootfs/etc/vconsole.conf) and the `localtime` link
  to suit your reality tunnel.
- one keymap everywhere: moonchild takes the console's (uk → gb), so the
  password types the same at the disk prompt and the lock screen
- caps lock is escape and the modifiers are where they belong on Apple
  and a few other keyboards ([the hwdb](rootfs/etc/udev/hwdb.d/90-sc-kbd.hwdb))
- moonchild from its own signed pacman repo, so it updates with
  `pacman -Syu`. Until the repo's key is in rootfs (below), or if the
  repo is down, auryn builds it from source instead.

## Logging in, and out

There is no display manager. There is agetty, which was here first, and
a few lines of `.bash_profile`. The disk's password is the only one you
type at boot: whoever knows it has already proved who they are, so tty1
logs you in by itself and starts moonchild.

That happens **once per boot**. After it, tty1 asks for the password like
any other console, and logging in there starts moonchild again.

| what happens | then |
|---|---|
| you quit moonchild (mod+ctrl+backspace) | back in your shell on tty1, still logged in. `logout`, or ctrl+d, for the password prompt |
| you quit it while it's locked | you can't: locked, it ignores every binding but the volume and brightness keys, ctrl+alt+backspace included |
| you start a terminal (mod+t) or anything else from the lock screen, to type into blind | you can't, same reason. The lock surface gets the keyboard, nothing else |
| moonchild crashes, or the kernel's OOM killer takes it | password prompt |
| something kills or stops it while it's locked | password prompt |
| alt+sysrq+k, e or i at the lock screen | password prompt. After k it can take ~25s: k kills logind too, and login waits that long for it before giving up |
| the locker crashes | still locked: moonchild stays locked until a locker unlocks it |
| ctrl+alt+F2 | another console, password prompt |

How it knows which is which:

- **Once per boot.** The getty on tty1 (a drop-in auryn writes into
  `/etc/systemd/system/getty@tty1.service.d/`) logs you in only if
  `/run/autologin` doesn't exist yet, and creates it first. `/run` is
  cleared at every boot and only root can write to it. If it can't make
  the file you get the password prompt: it fails closed.
- **Quit, or anything else.** moonchild exits 0 only when you quit it,
  and it refuses to quit while locked. A crash, a kill or a signal exits
  anything but 0, and `.bash_profile` answers that by ending the login,
  rather than handing your shell to whoever is at the keyboard. It's a
  shell function, so starting moonchild again from that shell is guarded
  the same way.

The classic autologin hole is a desktop that dies and leaves a logged-in
shell, or a getty that logs you straight back in. This design exists to
close both.

Quit to the shell and walk away, though, and it's an open console: a
bare tty has no swayidle, so nothing locks it for you. `vlock -a`
(already installed) will, if you remember. Remembering is the hard part.
It always is.

`test/checks` attacks all of this in the VM every run. It:

- runs the getty's own script against a stand-in agetty in a private
  `/run`: it logs in the first time only, and never when the marker
  can't be written. It also checks the user can't remove the marker, and
  that no other console logs in by itself;
- ends moonchild with SIGKILL, TERM, HUP, INT, SEGV and ABRT, and each
  must end at a password prompt with no shell left. SIGUSR1 (the screen
  going off) must not end it;
- types a wrong password at tty1 and restarts the getty: password prompt;
- locks moonchild and presses mod+ctrl+backspace and ctrl+alt+backspace,
  and types a wrong password at the lock screen: still up, still locked;
- presses mod+t at the lock screen, types `touch locked` blind and presses
  Print: no terminal, no file, no screenshot. Unlocked, the same keys must
  work, so the locked test means something;
- switches to tty2 from the lock screen, where it must ask for the
  password and log in to a shell, not a second desktop. Switching back,
  moonchild must still be locked;
- kills the locker: moonchild must stay locked, keys and all, until a new
  locker unlocks it with the password;
- quits with mod+ctrl+backspace, and must leave you logged in at the
  shell with nothing of the desktop running. It starts moonchild again
  from that shell and quits with ctrl+alt+backspace, which must also
  leave you at the shell. It starts it once more, with a job running
  and one stopped in that shell (a plain `exit` would refuse to leave
  them), locks it and kills it. That must end the login, and the jobs. Logging out must give a password prompt;
- presses alt+sysrq+k, +e and +i on the lock screen, e and i a boot each
  since they kill everything but init. Each must end at a password
  prompt, with nothing of yours left on tty1.

## Grimoire

Everything that happens happens because of a file in here. There is no
hidden directory where the real decisions get made. That's exactly what
they'd want you to think, but in this case it also happens to be true.

| file                         | what                                                                                                               |
|------------------------------|--------------------------------------------------------------------------------------------------------------------|
| [`auryn`](auryn)             | the installer                                                                                                      |
| [`packages`](packages)       | what gets installed                                                                                                |
| [`rootfs/`](rootfs)          | copied onto the new system before pacstrap                                                                         |
| [`machines/`](machines)      | `machines/<model>/` copied after `rootfs/`, onto the machine whose firmware says it's `<model>` (`/sys/class/dmi/id/product_name`) |
| [`home/`](home)              | copied into the new user's home                                                                                    |
| [`test/vm`](test/vm)         | runs auryn in qemu and checks the result                                                                           |
| [`test/checks`](test/checks) | what gets checked, run as root inside the installed system                                                         |
| [`survey`](survey)           | read-only report on a running system: packages, services, and every file in /etc that has drifted from its package |
|                              |                                                                                                                    |

To change the system, edit `packages`, or drop a file in `rootfs/` or
`home/`. For one model only, drop it in `machines/<model>/`.

`packages` explains itself: words are package names, anything after a
`#` is ignored, and the whole file goes to one pacstrap with whatever the
hardware needs.

A file in `rootfs/` must be unowned, or a package's config file: pacman
keeps ours and leaves its own beside it as `.pacnew`. Anything else and
pacman refuses, loudly, the way it should.

A file named `<file>.lowram` in `rootfs/` or `home/` is added to the end
of `<file>` on machines with less than 8GB of RAM, and dropped on the
others. That's the same split `~/etc` makes when it tangles: librewolf's
low-RAM prefs, huge pages on request.

`rootfs/` and `home/` hold plain files, the output of tangling `~/etc`,
never the org files themselves. auryn is bash and nothing but bash. Your
dotfiles are your reality tunnel: change `~/etc`, tangle it as usual,
and copy what changed across. auryn builds the tunnel. It doesn't argue
with it.

`sudo ./survey > survey.txt` on a running machine shows what to bring
home.

## The moonchild repo

Trust no one. Then, having established that, trust exactly one key.

moonchild's CI signs every package and the database with a key that
lives only in its `REPO_KEY` secret, and it refuses to publish without
it. auryn adds the repo with `SigLevel = Required` and trusts that one
key, so a package signed by anyone else, or by no one, stops the
install. Make the key once, somewhere it never touches a disk:

```sh
export GNUPGHOME=$(mktemp -d)
gpg --batch --passphrase '' --quick-gen-key 'moonchild repo' ed25519 sign never
fpr=$(gpg --with-colons --list-keys | awk -F: '/^fpr/{print $10; exit}')
gpg --armor --export-secret-keys "$fpr" | gh secret set REPO_KEY -R tslight/moonchild
mkdir -p rootfs/usr/share/pacman/keyrings
gpg --export "$fpr" > rootfs/usr/share/pacman/keyrings/moonchild.gpg
echo "$fpr:4:" > rootfs/usr/share/pacman/keyrings/moonchild-trusted
rm -rf "$GNUPGHOME"
```

Lose it and make another: the key only ever lives in the secret and in
`rootfs/`, so replacing both is all it takes. If anyone else ever gets
it, you are in Chapel Perilous, and the way out is the same: a new key.
(Chapel Perilous has two exits, paranoia and agnosticism. This one is
labelled `gpg`.)

## Testing

Belief is the death of intelligence. So nothing here is believed. It's
installed into a VM and looked at, every time.

| command | what |
|---|---|
| `test/vm` | install into a fresh qemu disk, then boot it and check |
| `test/vm install` | just the install |
| `test/vm check` | boot, unlock, log in as the user, then run `test/checks` as root, ending with the login attacks; then two more boots for sysrq e and i |
| `MOONCHILD_SRC=~/src/moonchild test/vm check` | the same, with that checkout's moonchild built and swapped in: moonchild tested before it's pushed |
| `test/vm look` | boot it in a window, already unlocked |

It's unattended. It boots the latest Arch ISO under UEFI with a serial
console, shares this working tree over 9p, plants a saved wifi network
on the ISO, and types auryn's answers for it. It also adds a 2G decoy
disk that auryn had better refuse.

It needs `qemu-desktop`, `edk2-ovmf` and `passt`. The ISO, disks and logs
live in `~/.cache/auryn`, along with `pkg/`, a package cache shared by
every run, so each package is downloaded once. `MEM=`, `CPUS=` and
`DISKSIZE=` to taste.

GitHub runs the same on every push and pull request, and weekly, since
Arch moves on even when auryn doesn't
([`.github/workflows/test.yml`](.github/workflows/test.yml)). It
shellchecks every script, then runs `test/vm` whole in an `archlinux`
container with the runner's KVM passed in. If it fails, the VM's logs
are attached to the run.

## Caveats

- The disk is wiped. All of it. That's the point. Kallisti.
- A `KEYMAP` that systemd's `kbd-model-map` doesn't know leaves moonchild
  on its default (us), and the password then types differently at the
  disk prompt and the lock screen. uk, us, de, fr, jp106, dvorak and
  friends are fine.
- UEFI only. If your machine boots BIOS, it's older than some of the
  people reading this, and it has earned its rest.
- Everything in this README is true, except the parts that aren't. Which
  parts are which is left as an exercise for the reader. That's what the
  VM is for.

Think for yourself, schmuck. And if you can't, at least read the script
before you run it as root. It's short, and that's not a coincidence.

*Hail Eris. All hail Discordia. Fnord.*
