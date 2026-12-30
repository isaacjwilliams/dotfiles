;; Only Helix with Steel plugins reads this file. `mise run helix` builds it and
;; installs the file tree.
(require "grove/grove.scm")
(require "helix/keymaps.scm")

(grove-start! #:visibility 'always)

(keymap (global)
  (normal
    (space
      (e ":grove-focus!")
      (E ":grove-visibility-toggle!"))))
