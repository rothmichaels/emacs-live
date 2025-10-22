;;; highlight-patch.el --- Patch for highlight.el Emacs 29+ compatibility  -*- lexical-binding: t; -*-

;; Copyright (C) 2025 Claude Code

;; This file provides compatibility patches for highlight.el to work
;; with Emacs 29+ where facemenu-menu was removed.

;;; Commentary:

;; The highlight.el library (bundled with floobits) tries to add menu
;; items to `facemenu-menu`, which was removed in Emacs 29.1.
;;
;; This patch provides a compatibility layer that:
;; 1. Creates a dummy facemenu-menu variable if needed
;; 2. Wraps easy-menu-add-item to gracefully handle facemenu-menu
;; 3. Allows highlight.el to load without errors
;;
;; The menu items won't appear, but all other highlight functionality
;; (used by floobits for collaborative highlighting) will work.

;;; Code:

(defvar highlight-patch--original-easy-menu-add-item nil
  "Original easy-menu-add-item function before patching.")

(defun highlight-patch-enable ()
  "Enable the highlight.el compatibility patch for Emacs 29+."
  (interactive)

  ;; Create dummy facemenu-menu if it doesn't exist
  (unless (boundp 'facemenu-menu)
    (defvar facemenu-menu nil
      "Dummy variable for highlight.el compatibility.
This variable was removed in Emacs 29.1 but is still referenced
by older versions of highlight.el."))

  ;; Also create facemenu-mouse-menu for completeness
  (unless (boundp 'facemenu-mouse-menu)
    (defvar facemenu-mouse-menu nil
      "Dummy variable for highlight.el compatibility."))

  ;; Wrap easy-menu-add-item to ignore facemenu-menu operations
  (unless highlight-patch--original-easy-menu-add-item
    (setq highlight-patch--original-easy-menu-add-item
          (symbol-function 'easy-menu-add-item))

    (defun easy-menu-add-item (menu path item &optional before)
      "Wrapper for easy-menu-add-item that ignores facemenu operations.
Calls the original function unless MENU is `facemenu-menu' or
`facemenu-mouse-menu', which were removed in Emacs 29+."
      (if (or (eq menu facemenu-menu)
              (eq menu 'facemenu-menu)
              (eq menu facemenu-mouse-menu)
              (eq menu 'facemenu-mouse-menu))
          ;; Silently ignore facemenu operations
          nil
        ;; Call original function for other menus
        (funcall highlight-patch--original-easy-menu-add-item
                 menu path item before)))))

(defun highlight-patch-disable ()
  "Disable the highlight.el compatibility patch."
  (interactive)
  (when highlight-patch--original-easy-menu-add-item
    (fset 'easy-menu-add-item highlight-patch--original-easy-menu-add-item)
    (setq highlight-patch--original-easy-menu-add-item nil)))

;; Auto-enable the patch when this file is loaded
(highlight-patch-enable)

(provide 'highlight-patch)

;;; highlight-patch.el ends here
