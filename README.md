# Ansible Setup PC

## About

This repository contains ansible playbooks and some scripts
to setup up a new linux computer to my personal needs.

I choose to run ansible-playbook locally on the host I want to configure.

### Installation

On new host (as root):

```shell
  useradd -m cs
  passwd cs
  usermod -a -G wheel cs
  echo "cs ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/cs
  pacman -Sy --needed archlinux-keyring
  pacman -Syu
  pacman -S vim git github-cli w3m openssh ansible
```

Login as user cs, then:

```shell
  git clone https://github.com/headoop/setup-new-host.git
```

1. For a very basic command line setup on Arch, Debian, Ubuntu or Fedora/Redhat.
   This play has to be run as root, if the default user isn't already present.

   ```shell
      cd setup-new-host
      ansible-playbook -i hosts 01-bootstrap.yml
   ```

   All other playbooks are meant for Arch Linux.

2. Now for a full setup, but without desktop environment:

   ```shell
      ansible-playbook -i hosts 04-setup.yml
   ```

   Many cli programs are installed, some services are setup.

   Important git repos are cloned to ~/git/ and some files are installed
   into ~/.local/bin or /usr/local/bin and /usr/local/share/.

   Cron entries are put into root and users crontab files.

3. To install Gnome desktop run 05-setup-gnome.yml after you run 04-setup.yml playbook:

   ```shell
      ansible-playbook -i hosts 05-setup-gnome.yml
   ```

4. Edit and run 06-gnome-extensions.yml

   ```shell
      ansible-playbook -i hosts 06-gnome-extensions.yml
   ```

5. Run 07-setup-dconf.yml
   sets some keyboard shortcuts for Gnome, mainly workspace
   switching and moving programs to other the desktops, but also some other stuff.

   ```shell
      ansible-playbook -i hosts 07-setup-dconf.yml
   ```

6. Run 08-nextcloud-client-setup.yml to autostart Nextcloud client

7. Run 09-postfix.yml to setup postfix
   for sending mails from the command line.

8. Run 10-todotxt.yml to setup todo.sh
   for managing my todos.

9. Run 11-reflector.yml to setup reflector
   for updating the pacman mirrorlist weekly.

10. Run 13-cups.yml to to install and configure cups
    and setup some printers.

11. Run 14-mpd.yml to setup mpd and ncmpcpp

### TODO - not yet ansiblelized :-)

- setup ecryptfs
