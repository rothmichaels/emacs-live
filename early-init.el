;;; early-init.el --- Early initialization -*- lexical-binding: t; -*-

;; Copyright (C) 2025

;; This file is part of Emacs Live

;;; Commentary:

;; This file is loaded before init.el and package initialization.
;; It's used for early configuration that needs to happen before the
;; main initialization process.

;;; Code:

;; Fix for MacPorts Emacs native compilation issue
;; See: https://trac.macports.org/ticket/71528
;;
;; Native compilation on MacPorts Emacs 30.2 with +nativecomp fails
;; when generating trampolines because the linker cannot find libemutls_w.a
;; This sets LIBRARY_PATH so libgccjit can find the required GCC libraries.
;;
;; We set this unconditionally on macOS when the GCC directories exist,
;; as native-compile feature may not be loaded yet during early-init.
(when (eq system-type 'darwin)
  (let ((gcc-lib-path "/opt/local/lib/gcc15")
        (gcc-runtime-path "/opt/local/lib/gcc15/gcc/aarch64-apple-darwin24/15.1.0"))
    (when (and (file-directory-p gcc-lib-path)
               (file-directory-p gcc-runtime-path))
      (setenv "LIBRARY_PATH"
              (concat gcc-lib-path ":"
                      gcc-runtime-path
                      (when-let ((existing-path (getenv "LIBRARY_PATH")))
                        (concat ":" existing-path))))
      (message "early-init.el: Set LIBRARY_PATH for native compilation fix"))))

;;; early-init.el ends here
