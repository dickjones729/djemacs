This repo contains my emacs .el files and some other stuff


Using git stow in conjunction with my djemacs repository

From the djemacs repository directory, that is
#+begin_src shell
  djones …/djemacs on  main:main (821919f) [?]
  +1  pwd
  /home/djones/repos/djemacs
#+end_src

Then run stow as follows:
#+begin_src shell
  $ stow -t ~ --verbose=3 starship
  $ stow -t ~ --verbose=3 emacs
  $ stow -t ~ --verbose=3 bash
#+end_src


