<!-- fnord -->
<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:140a2e,55:3a1f86,100:e2a91b&height=120&section=header&text=auryn&fontSize=64&fontColor=fff1a8&fontAlignY=62&animation=fadeIn" alt="auryn" width="100%">

<img src="assets/auryn.svg" width="260" alt="AURYN: two serpents, each with its teeth in the other's tail. If you can read this, the snakes have finished eating each other. fnord">
<br>

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&size=15&pause=1400&color=D16DFF&center=true&vCenter=true&width=640&lines=boot.+type+install.+answer+eight+questions,+mostly+with+enter.;never+give+up.+good+luck+will+find+you.;an+Arch+ISO+goes+in.+a+desktop+comes+out.;enter,+enter,+enter.+one+password.+no+regrets*;693+lines+of+bash+and+a+head+full+of+fnords;written+by+someone+who+should+be+doing+something+else;now+with+more+snake.+and+a+luckdragon;the+front+fell+off;*some+regrets" alt="enter, enter, enter, one password, no regrets (some regrets)">

[![test](https://github.com/tslight/auryn/actions/workflows/test.yml/badge.svg)](https://github.com/tslight/auryn/actions/workflows/test.yml)
![bash](https://img.shields.io/badge/bash-and_only_bash-3a1f86?labelColor=140a2e&logo=gnubash&logoColor=fff1a8)
![lines](https://img.shields.io/badge/lines-548-e2a91b?labelColor=140a2e)
![yaml](https://img.shields.io/badge/yaml_in_the_installer-0-e2a91b?labelColor=140a2e)
![slack](https://img.shields.io/badge/slack-maximal-d16dff?labelColor=140a2e)
![fnords](https://img.shields.io/badge/fnords-you_can't_see_them-0d1117?labelColor=140a2e)
![license](https://img.shields.io/badge/license-ISC-3a1f86?labelColor=140a2e)
![pope](https://img.shields.io/badge/you_are-a_pope-d16dff?labelColor=140a2e)
![luckdragon](https://img.shields.io/badge/luckdragon-on_call-fdebd6?labelColor=140a2e)
![nothing](https://img.shields.io/badge/the_Nothing-spreading-0d1117?labelColor=140a2e)

</div>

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
hands him a grain of sand, which is all that's left of Fantasia, and
tells him to wish. (In the book it's AURYN round his neck instead, and
every wish costs him a memory. Arch users will recognise the pricing
model.) This is that, for laptops. auryn takes a freshly booted Arch ISO and leaves behind a
[moonchild](https://github.com/tslight/moonchild) desktop and nothing
else. The Nothing is a feature. The Nothing has always been a feature.
They just never put it in the release notes.

It is one bash script: the only language that runs everywhere and is
nobody's idea of a good time. It does not tangle, compile, template,
containerise, orchestrate or believe in anything. It copies files and
runs pacman. Convictions cause convicts. Shell scripts make computers. The
Illuminati, if they exist (they do, and they don't), use Gentoo.

### The genie

<div align="center">
<img src="assets/falkor.gif" width="420" alt="Falkor, the luckdragon, swimming through a starry sky, ears flapping, looking pleased with himself">
<br><sub>Falkor, the luckdragon: chief of staff, head of QA, the entire support team</sub>
</div>

Every quest needs a luckdragon. Atreyu had one. Now you do. Falkor is
the genie of this project, and like all the best genies he grants no
wishes at all: AURYN does that. He just turns up when it all looks
hopeless, laughs that enormous laugh, and somehow it works out. This is
also, I'm obliged to tell you, the project's entire testing strategy,
release process and roadmap.

He'll talk you through the install, in white. He has opinions. When
pacman's download fails and the Swamps of Sadness close
over your head, he'll be the one saying "never give up, and good luck
will find you", which is lovely, and also not a retry policy. (There is
a retry policy. It's three times. It's under `retry` in the source,
and he doesn't know about it, and we don't tell him.)

At the end of the film Bastian rides Falkor down a real street and
chases the bullies into a skip. This is the support policy.

### Who is this for?

Me. Then, in descending order of likelihood: future me, who will have
forgotten all of this; the VM, which runs it more often than I do; and
you, by accident, while looking for something better. There *is*
something better. There are dozens. archinstall has a menu. Some of them
have logos that aren't two snakes eating each other. This is a local
installer, for local laptops. There's nothing for you here. We'll have
no trouble here.

It exists because I reinstalled Arch so many times that typing the same
forty commands started to feel like a devotional practice, and the only
cure for a devotional practice is to automate it and then write an
unreasonably long README about it, which is a different devotional
practice. This is how religions get started. Ask the SubGenius. Ask
anyone who has ever said "I'll just write a quick script".

Do one thing and do it adequately, on a good day, in a VM, with the wind
behind it.

## Invocation

1. Download [the auryn ISO](https://github.com/tslight/auryn/releases/download/iso/auryn-x86_64.iso)
   and [its sha256](https://github.com/tslight/auryn/releases/download/iso/auryn-x86_64.iso.sha256).
   Check one against the other. You won't. Nobody does. That's how they
   get you. The sha256 only proves the download wasn't mangled; to prove
   it's mine, built by CI from this repo and nobody else's laptop:
   `gh attestation verify auryn-x86_64.iso -R tslight/auryn --source-ref
   refs/heads/main --signer-workflow tslight/auryn/.github/workflows/test.yml`
   (main's CI, and no other branch's or workflow's).
2. Put it on a stick:

   ```sh
   dd if=auryn-x86_64.iso of=/dev/sdX bs=4M oflag=sync status=progress
   ```

   Check `/dev/sdX`. Then check it again. Then read [the disk
   question](#the-disk-question) and think about what you've done.
3. Boot it under UEFI. You get a root shell, a large gold and silver
   snake, and an itch.
4. Type `install`.

<div align="center">
<img src="assets/iso.gif" width="900" alt="the auryn ISO: boot, the snake, install, a wifi menu, five questions, and then a lot of pacman">
<br><sub>the real thing, in a VM, sped up, because nobody needs to watch pacman think</sub>
</div>

`install` runs auryn, which asks your keyboard and your timezone first,
so that anything typed after is typed on the right keys. Then it finds
the network: a cable, by itself; no cable, a menu of the wifi networks
it can hear, strongest first. Pick one by number or by name (or type
the name of a hidden one), type its passphrase (shown as you type it,
as OpenBSD does: wifi passphrases are line noise, and it's not the
disk's), and it's remembered, by
the ISO and then by the installed system, so that's the last time you
type that password. (`wifi` is the menu on its own, for the indecisive.)
auryn pulls the latest of everything from the Arch repos, so nothing on
the stick goes stale but the stick. With arguments, `install` is still
coreutils' `install`, because I'm not a monster. ctrl+c, at any point,
to lose your nerve with dignity.

The questions, OpenBSD style, with the answer in brackets for those of
us who'd rather press enter than think:

```
keymap, e.g. us, de, fr [uk]:
timezone (tab completes) [Europe/London]:
disk, by number or name [1]:
hostname [falkor]:
username [oxff]:
your name, for git and mail [~Not Toby]:
email [0x2b@0xff.art]:
password (for the disk, the user and root):
```

Eight, which is five and three, and three is what you get when you
stop counting the ones you only pressed enter at, which is the whole
trick of the Law of Fives. The defaults are mine, because it's my
installer; yours are an answer away. The hostname is a different
character or place from Fantasia or *Illuminatus!* each time, none
longer than nine letters, because you'll be typing it into ssh for
years. Your name and email go into git and Emacs, so the commits and
the mail are yours and not mine. Then a summary of every answer, and
the disk's name typed out to wipe it (or `no`, to start again). Then it gets on with it. Pull the stick, reboot,
type the password once (for the disk), and you're in. You're in what,
exactly, is covered below, under [What you get](#what-you-get), and
above, under "a black screen".

> **Side note: no auryn ISO?** Arch's own ISO works just as well, because
> auryn is written for it first and the auryn ISO is just Arch's with a
> welcome mat. One exception: Arch's ISO has no driver for the Broadcom
> wifi in 2012-2017 MacBooks, so there it's a cable, a USB ethernet
> dongle or a phone's USB tethering. Boot it, get online (`iwctl station wlan0 connect
> <network>`), then:
>
> ```sh
> curl -L https://github.com/tslight/auryn/archive/main.tar.gz | tar xz
> auryn-main/auryn
> ```
>
> Yes, that's curl into tar into running a stranger's shell script as
> root. I am the stranger. I wouldn't trust me either. [Read it
> first](auryn): it's 693 lines, and a good many of them are comments in
> which I explain myself, which is the same thing as apologising, only
> longer. If the two ISOs ever disagree, Arch's is right and mine is the
> bug. It usually is.

### Where you are

Two questions, apart, because a British keyboard goes on holiday and
comes back with a tan and the same keys.

The keyboard sets the keys everywhere (the console, the disk prompt,
moonchild, via systemd's `kbd-model-map`, what `localectl` uses: uk →
gb) and the language: English, that country's way where glibc has it,
else en_US. It's English everywhere because I can barely manage the
one. It's loaded the moment you answer, so the wifi passphrase and the
password you type next are the ones the disk prompt expects later. I
learnt this the way you'd think.

The timezone sets the clock, and its country the wifi's channels and
power. Tab completes it, so you don't have to know how Kolkata is
spelled; I didn't. Old names and any case are fine (`utc`,
`US/Eastern`).

| | uk, Europe/London (enter, enter) | us, America/New_York | de, Europe/Berlin |
|---|---|---|---|
| keys | uk, desktop gb | us | de |
| language | en_GB | en_US | en_US |
| the clock | Europe/London | America/New_York | Europe/Berlin |
| wifi rules | GB | US | DE |

<div align="center"><img src="assets/autologin.png" alt="fnord login: moon (automatic login)"></div>

One password does everything: the disk, you, and root. Every man, woman
and child is root on their own laptop, which makes every one of you a
pope. Act accordingly. Excommunicate freely. (In the VM the machine is
called `fnord` and the user `moon`. If you can't see why that's funny,
that's the fnord working.)

### The auryn ISO, for the curious

It's Arch's own install medium, built from Arch's own recipe, archiso's
`releng`, on the day, with as little changed as I could manage, which, if
you've read this far, you'll know is a first. Root's shell is bash, with
the installed system's dotfiles, console font and keyboard (caps lock is
escape), and auryn's defaults (uk keys, en_GB, London's clock), so the
installer already feels like home. Home, in this case, is
a black screen and a large ascii AURYN. Plus `install`, `wifi`, and a
login message with opinions. That's it. There's no fork of anything to
fall behind: every build starts from whatever Arch's recipe is that day.

What it doesn't have is most of Arch's ISO: no editors, no rescue kit,
no VPNs, no speech, no memtest, no BIOS boot, no VM guest agents, no
firmware for nvidia's graphics (the console doesn't need them) and no
filesystems auryn doesn't make. [`iso/packages`](iso/packages) is the
whole list, and it fits on a postcard. The ISO comes out at well under
a gigabyte, about two thirds of Arch's. It does have one thing Arch's
lacks: `wl`, the driver for the Broadcom wifi in 2012-2017 MacBooks,
compiled for the ISO's kernel when it's built, because a MacBook Air has
no ethernet port and nobody should need a dongle to install an operating
system. For anything else, Arch's ISO is still right there, being
excellent.

CI rebuilds it weekly and on every push to main, and only publishes one
that boots, installs, and passes every check under [Testing](#testing),
which is a higher bar than I hold myself to. To build your own, `test/vm
iso` does it in a VM of Arch's ISO, so you don't even need root; or, as
root on Arch with archiso, [`iso/build`](iso/build).

### The disk question

The only question that can really hurt you, so auryn is paranoid about
it, which is the correct amount of paranoid. It only offers disks it
could safely take, and says why it skipped the rest:

```
:: disk (everything on it will be destroyed)
  not /dev/sda: the Arch ISO is on it
  not /dev/mmcblk0: 2G is too small
 1) /dev/nvme0n1  476.9G nvme   SAMSUNG MZVL2512HCJQ-00BL7
disk, by number or name [1]:
```

Never offered:

- the stick the ISO booted from, even after `copytoram` has unmounted it
  (it's recognised by the ISO's own UUID, not by where it's mounted)
- anything mounted, swapped to, or holding an open LUKS, LVM or RAID
  volume
- anything read-only, or smaller than 16G

Pick one, and at the end it shows you every answer and what's on the
disk now (partitions, filesystems, labels: that NTFS partition called
"Windows" is a hint), then makes you type the disk's name before it
touches anything. Before it wipes, it TRIMs the whole disk, so the SSD
starts as fresh as the day it was made, more or less. None of which
defends against typing the name of the wrong disk with total confidence.
Nothing does. Only the madman is absolutely sure. I have been that
madman. Ask my old backups. You can't. That's the point.

### Knobs

Set them in the environment before running it. All optional.

| variable         | default                      | what                                                                                         |
|------------------|------------------------------|----------------------------------------------------------------------------------------------|
| `SWAP`           | `4G`                         | the swapfile's size                                                                          |
| `KERNEL_ARGS`    |                              | extra kernel command line, e.g. `console=ttyS0`                                              |
| `PKGCACHE`       |                              | a package cache to read and fill, e.g. on a usb stick, so the next machine downloads nothing |
| `MOONCHILD`      | github.com/tslight/moonchild | where moonchild's source lives                                                               |
| `MOONCHILD_REPO` | its releases                 | where its signed pacman repo lives                                                           |

## What it looks like

Like a black screen, mostly. That's the aesthetic. That's also the
budget. Here it is booting in the VM: firmware, the disk's password,
autologin, and then the bits you came for: a terminal,
[yazi](https://github.com/sxyazi/yazi),
[bottom](https://github.com/ClementTsang/bottom), and the lock screen,
which stays black until you type, goes purple while you do, and is gone
when you get it right.

<div align="center">
<img src="assets/tour.gif" width="900" alt="the installed system, booting in qemu and being shown around by a script that types about as fast as I do">
</div>

<table>
<tr>
<td><img src="assets/terminal.png" alt="foot, lsd and systemd-analyze"></td>
<td><img src="assets/yazi.png" alt="yazi in /etc"></td>
<td><img src="assets/bottom.png" alt="bottom, watching nothing happen"></td>
</tr>
<tr>
<td align="center"><sub>foot. userspace up in 4s, roughly the length of my attention span</sub></td>
<td align="center"><sub>yazi in <code>/etc</code>, where the bodies are buried</sub></td>
<td align="center"><sub>bottom, watching nothing happen, very efficiently</sub></td>
</tr>
</table>

Down the left is moonchild's bar: workspaces at the top, the windows in
the middle, the clock at the bottom, because something had to go at the
bottom and the clock didn't complain. There's no wallpaper. There will
never be a wallpaper. A wallpaper is an admission that you look at your
desktop, and I'm not ready to talk about that.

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
- TRIM all the way down: the whole disk discarded before partitioning
  (the ssd starts as fresh as a secure erase would leave it, minus the
  hdparm rituals), discards allowed in the LUKS2 header, a weekly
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
  regulatory domain follows the timezone (Europe/Berlin → DE)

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
- in the VM it installs 42 packages. This was not planned. Nothing ever
  is. 23 would have been funnier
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
  linux-firmware if none is recognised, or a network card's vendor
  isn't: no wifi on first boot is worse than a few hundred MB)
- intel va-api for video decoding, sof-firmware for modern laptop audio,
  broadcom-wl for the wifi Apple loved
- bluez when there's bluetooth, but off: `systemctl enable --now
  bluetooth` when you want it (and `rfkill unblock bluetooth` on the
  MacBooks, whose tlp switches the radio off while it's idle). A radio that listens for strangers can
  wait to be asked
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
- the keys, language, clock and wifi rules of [where you
  are](#where-you-are), or of your reality tunnel
- one keymap everywhere: moonchild takes the console's (uk → gb), and so
  does the disk prompt, so the password types the same at boot and at
  the lock screen
- caps lock is escape and the modifiers are where they belong on Apple
  and a few other keyboards ([the hwdb](rootfs/etc/udev/hwdb.d/90-sc-kbd.hwdb))
- moonchild from its own signed pacman repo, so it updates with
  `pacman -Syu`. If the repo is down, auryn builds it from source
  instead, and tells you, sheepishly.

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
close both. I know about both because I've fallen down both. The tests
below are what scar tissue looks like when it's written in bash.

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
| [`iso/`](iso)                | the auryn ISO: `build`, and what it adds to Arch's: root's login and `install`, the greeting, the wifi menu       |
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
installed into a VM and looked at, every time. I don't trust my code, and
after reading it, neither should you; but the VM has read it more times
than either of us, and it has stopped complaining. That's either a good
sign, or it's given up on me too.

| command | what |
|---|---|
| `test/vm` | install into a fresh qemu disk, then boot it and check |
| `test/vm install` | just the install |
| `test/vm check` | boot, unlock, log in as the user, then run `test/checks` as root, ending with the login attacks; then two more boots for sysrq e and i |
| `MOONCHILD_SRC=~/src/moonchild test/vm check` | the same, with that checkout's moonchild built and swapped in: moonchild tested before it's pushed |
| `test/vm look` | boot it in a window, already unlocked |
| `test/vm iso` | build the auryn ISO, inside Arch's |
| `ISO=auryn test/vm` | all of the above from the auryn ISO, after [`test/isochecks`](test/isochecks) on it, wired and with no network at all |
| `ISO=auryn test/vm offline` | just the boot with no network, where `install` must find wifi |

It's unattended. It boots the latest Arch ISO, Arch's own, under UEFI with a serial
console, shares this working tree over 9p, plants a saved wifi network
on the ISO, and types auryn's answers for it. It also adds a 2G decoy
disk that auryn had better refuse.

It needs `qemu-desktop` and `edk2-ovmf`, and `passt` if you have it:
without it qemu's own network does, slowly. The ISO, disks and logs
live in `~/.cache/auryn`, along with `pkg/`, a package cache shared by
every run, so each package is downloaded once. `MEM=`, `CPUS=` and
`DISKSIZE=` to taste.

GitHub runs the same on every push and pull request, and weekly, since
Arch moves on even when auryn doesn't
([`.github/workflows/test.yml`](.github/workflows/test.yml)). It
shellchecks every script, then runs `test/vm` whole in an `archlinux`
container with the runner's KVM passed in. Alongside, it builds the
auryn ISO and runs `ISO=auryn test/vm` on it, and publishes it only if
that passes. If either fails, the VM's logs are attached to the run.

The ISO's wifi menu is tested against real wifi, of a sort: the kernel's
`mac80211_hwsim` fakes two radios that can only hear each other, and iwd
makes one of them an access point. Wrong passphrase, right passphrase,
and a boot with no network at all, where `install` has to offer the
wifi itself. Simulated radios, simulated network, simulated competence. Two
out of three are real enough for the tests.

## FQA

Frequently Questioned Answers, in the tradition of better operating
systems than this.

**Is this affiliated with Arch Linux?**
No, and Arch would like you to know that too. auryn uses Arch's ISO,
Arch's repos and Arch's tools, the way a hermit crab uses a shell.

**Why not archinstall?**
archinstall has a menu, a config format, translations and a team. auryn
has me, and I'm busy. Choose wisely.

**Why bash?**
Because it's there, on every Arch ISO ever made. Like Everest, but with
more quoting.

**Where's the config file?**
You're looking at it. It's called [`packages`](packages), plus
[`rootfs/`](rootfs). Or [`auryn`](auryn), if you're brave. There is no
YAML. There will never be YAML.

**Can I have GNOME?**
You can have whatever you like. Not here.

**Does it do BIOS? Secure boot? Dual boot? Btrfs? Snapshots? A swap partition?**
No. No. No. No. No. No. The Law of Fives was violated there, and I
apologise to Eris.

**Will it run on my old laptop?**
If it's from about 2012 or later, has an SSD and boots UEFI: yes, and
happily: every test installs and runs it in 1.5GB, which is the point.
Older than that: see Caveats, and your conscience.

**Will you add my feature?**
Let me check. No.

**It wiped the wrong disk.**
It showed you the disk's partitions, then made you type its name. Twice
told is fair warned. We'll have no trouble here.

**What happens when it breaks?**
The front falls off. That's not very typical, I'd like to make that
point. Then [`test/vm`](test/vm), then a fix, then a test that would
have caught it, which is the only kind of apology a shell script can
make.

**Is it secure?**
LUKS2 with argon2id, a signed package repo, no listening services, and a
lock screen that has been attacked more thoroughly than my self-esteem.
Which is to say: it's as secure as a laptop you left in a pub. Lock it.

**Why is the README longer than the script?**
Priorities.

**Who is Bob?**
If you have to ask, you haven't got Slack. If you've got Slack, you
don't need to ask. Either way, $1, please.

**Who is Falkor?**
The luckdragon. See [The genie](#the-genie). If you had to ask, see
also the film, and reconsider your childhood.

**Is it called auryn because it does what you wish?**
It's called auryn because it does what *I* wish, and the amulet looked
nice. Michael Ende disliked the film enough to take it to court. He'd
have liked this even less, and he'd have been right.

**Why does the installer quote Morla?**
We don't even care whether or not we care. That's why.

**Is any of this true?**
Yes. No. Fnord.

## Caveats

- The disk is wiped. All of it. That's the point. Kallisti.
- auryn only offers keymaps systemd's `kbd-model-map` knows, so
  moonchild gets the same keys. A handful (Czech, Slovak, Lithuanian,
  Hebrew, Tajik) still type a little differently on the console and the
  desktop, so a password with digits or their letters in it won't open
  the lock screen that opened the disk. Use a password of plain letters
  there, or a us keymap. I'd fix it properly, but that would mean
  writing keymaps, and I can barely write bash.
- UEFI only, 64-bit only, SSDs only: roughly 2012 onwards. Low-end is
  welcome; antique isn't. If your machine boots BIOS, has 32-bit EFI (the
  2006-2009 Macs) or spins its disk, it's older than some of the people
  reading this, and it has earned its rest. BIOS and 32-bit EFI, auryn
  says so and stops, rather than install something that won't boot. A
  spinning disk it doesn't check for: it just assumes an SSD in its
  tuning, and you get to find out what that means.
- It's tuned for the four laptops I own, a sample size that would get a
  statistician sectioned. It will work on yours the way a horoscope
  works on yours.
- Everything in this README is true, except the parts that aren't. Which
  parts are which is left as an exercise for the reader. That's what the
  VM is for.

## The Pantheon

auryn is held together by bash, spite, and confidence borrowed from
better people. Lest we forget:

<table>
<tr>
<td width="50%" align="center">
<img src="https://raw.githubusercontent.com/tinyopsec/tinyopsec/main/assets/terry.gif" width="190" alt="Terry A. Davis">
<br><sub>gif via <a href="https://github.com/tinyopsec">tinyopsec</a></sub>
</td>
<td width="50%">

**Terry A. Davis** (1969–2018) wrote TempleOS alone: the kernel, the
compiler, the language (HolyC), the editor, the games, the hymns.
640x480, 16 colours, no networking, on purpose. auryn is a bash script
that calls *other people's* programs, by someone who has never once been
spoken to by God, and only grudgingly by the compiler. Know your place.
I know mine. It's in a VM.

</td>
</tr>
<tr>
<td align="center"><img src="assets/templeos.png" width="320" alt="TempleOS, in all sixteen of its colours"></td>
<td align="center"><img src="assets/god.svg" width="100%" alt="God says: fnord"></td>
</tr>
<tr>
<td width="50%">

**Slackware**: one man, Patrick Volkerding, since 1993, still declining
to resolve your dependencies for you, on principle. Named after Slack,
which J.R. "Bob" Dobbs and the Church of the SubGenius would like you to
have, and which is mostly not having to do things. auryn salutes this,
and then resolves dependencies anyway, with pacman, out of cowardice.
Bob is not pictured. Bob has lawyers. The lawyers have more Slack than
I do.

</td>
<td align="center"><img src="assets/chao.svg" width="160" alt="the Sacred Chao, the hodge and the podge, spinning"><br><sub>the Sacred Chao: hodge, podge, apple. it spins. so do I</sub></td>
</tr>
<tr>
<td align="center"><img src="assets/mandala.gif" width="230" alt="a mandala from the Principia Discordia"><br><sub>from the Principia Discordia, which is in the public domain, because of course it is</sub></td>
<td width="50%">

**Discordia**, by way of **Robert Anton Wilson**, who taught a
generation that the map is not the territory, that every belief is a
reality tunnel, and that the fnords are in the places you don't look.
Most of this README is him, spread thinly over a shell script. Any
wisdom is his. Any bugs are mine. Any bugs that turn out to be wisdom
are Eris's, and she'll want them back.

</td>
</tr>
<tr>
<td width="50%">

**The Neverending Story**, the book (Michael Ende, 1979) and the film
(Wolfgang Petersen, 1984), which is the whole theme, in case the snakes
and the dragon were too subtle: for the name, the amulet, the Nothing,
Falkor, Morla, the Rockbiter and his big, strong hands, Gmork, the Southern
Oracle, Artax (we don't talk about Artax), and a lifelong suspicion that
a stolen book beats a bought one. If you've never seen it, go and see it
now. auryn will still be here. auryn is always here. That's the
problem. And
**suckless**, **9front** and every other small, stubborn, faintly
unhinged project that ever said no to a feature request and meant it.
I've never said no to a feature request. I've never *had* a feature
request. One day.

</td>
<td align="center"><img src="assets/kallisti.png" width="110" alt="the golden apple of discord: to the prettiest one. that's you, probably"><br><sub>ΚΑΛΛΙΣΤΙ: to the prettiest one</sub></td>
</tr>
</table>

### Where the pictures came from

- the gold and silver AURYN up top, after the film's, and the oracle
  were drawn for this repo, in python (which isn't bash, so the scripts
  live elsewhere, like a relative nobody talks about), and are ISC like
  everything else
- the screenshots, the tour and the ISO's gif are auryn's own VM,
  through qemu's monitor. The wifi networks in the gif are imaginary,
  which is the best kind
- the ascii AURYN that greets you on the ISO is traced from
  [AURYN](https://commons.wikimedia.org/wiki/File:AURYN.png) by Ariel,
  CC BY-SA 3.0, and so is CC BY-SA 3.0 itself
- Terry's gif is hotlinked from
  [tinyopsec](https://github.com/tinyopsec/tinyopsec)
- the TempleOS screenshot, the Sacred Chao (Trent Buck, modified by
  AnonMoos), the Principia Discordia mandala and the apple of discord
  are public domain, from Wikimedia Commons
- the wave and the typing are
  [capsule-render](https://github.com/kyechan99/capsule-render) and
  [readme-typing-svg](https://github.com/DenverCoder1/readme-typing-svg).
  The layout is lifted from [nwm](https://github.com/tinyopsec/nwm),
  which is the most honest thing in this file

---

<div align="center">

Think for yourself, schmuck. And if you can't, at least read the script
before you run it as root. It's short, and that's not a coincidence.
It's a cry for help.

*Hail Eris. All hail Discordia. Fnord.*

<sub>no animals were harmed in the making of this installer. two snakes
are eating each other, but they started it. a luckdragon was mildly
inconvenienced</sub>

<img src="assets/falkor-home.gif" width="280" alt="Falkor, flying home">

*But that is another story, and shall be told another time.*

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:e2a91b,45:3a1f86,100:140a2e&height=90&section=footer" alt="" width="100%">

</div>
<!-- fnord -->
