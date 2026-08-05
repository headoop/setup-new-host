arch-yay
=========

Install yay on an Arch based distro.

Requirements
------------

Git is needed to be installed and configured

Role Variables
--------------

***homedir*** Defaults to the $HOME of the current user

***srcdir*** Where the AUR package sources will be downloaded. defaults to $HOME/.src/

Dependencies
------------

None

Example Playbook
----------------

Including an example of how to use your role (for instance,
with variables passed in as parameters) is always nice for users too:

```
- hosts: arch
  roles:
     - { role: ansible.yay }
```

License
-------

BSD

Author Information
------------------

An optional section for the role authors to include contact information, or a website (HTML is not allowed).
