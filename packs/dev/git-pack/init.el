;;; git-pack/init.el
(live-add-pack-lib "transient")
(live-add-pack-lib "treepy")
(live-add-pack-lib "graphql")
(live-add-pack-lib "ghub")
(live-add-pack-lib "magit-popup")
(live-add-pack-lib "git-modes")
(require 'gitattributes-mode)
(require 'gitconfig-mode)
(require 'gitignore-mode)

(live-load-config-file "magit-conf.el")
