# emacs-init

A personal Emacs config. It needs Emacs 30 or later.

There is one branch per machine, and each branch is that machine's whole `~/.emacs.d`. `main` is one of them. Change the branch of the machine you mean; the others do not follow it. `dot-emacs-2023` is an older config and is not used.

To install, move any old `~/.emacs` and `~/.emacs.d` away, then clone the branch you want:

```bash
git clone --branch main https://github.com/gfrmin/emacs-init.git ~/.emacs.d
```

The first start downloads the packages. There is nothing to build or deploy: restart Emacs to use a change.
