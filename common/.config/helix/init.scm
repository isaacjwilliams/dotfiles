;; Only the Steel fork of Helix reads this file. Stock Helix ignores it.
;; Install the file tree: forge pkg install --git https://github.com/ivoronin/grove.hx.git --force
(require "grove/grove.scm")
(require "helix/keymaps.scm")

(grove-start! #:visibility 'always)

(keymap (global)
  (normal
    (space
      (e ":grove-focus!")
      (E ":grove-visibility-toggle!"))))
