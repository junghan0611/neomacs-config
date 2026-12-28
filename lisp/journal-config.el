;;; journal-config.el --- Weekly Org journal shortcuts -*- lexical-binding: t; -*-

;;; Code:

(use-package org-journal
  :pin nongnu
  :commands org-journal-new-entry
  :custom
  (org-journal-dir (expand-file-name "journal/" user-org-directory))
  (org-journal-file-type 'weekly)
  (org-journal-start-on-weekday 1)
  (org-journal-file-format "%Y%m%dT000000--%Y-%m-%d__journal_week%W.org")
  (org-journal-date-format "%Y-%m-%d %A")
  ;; The shortcuts do not rebuild the agenda or move tasks between files.
  (org-journal-enable-agenda-integration nil)
  (org-journal-carryover-items nil)
  :hook (org-journal-after-header-create . my/org-journal-set-day-id))

(defun my/org-journal-set-day-id ()
  "Give a new journal day heading its existing link anchor format."
  (org-set-property "CUSTOM_ID" (format-time-string "h-%Y-%m-%d")))

(defun my/org-journal-new-entry (&optional prefix)
  "Start a journal entry, leaving point at its title before the active timestamp.
With PREFIX, open today's journal and ensure its day heading without adding
an entry."
  (interactive "P")
  (org-journal-new-entry prefix)
  (unless prefix
    (save-excursion
      (end-of-line)
      (insert "\n" (format-time-string "<%Y-%m-%d %a %H:%M>")))))

(defun my/org-journal-last-entry ()
  "Visit the current week and go to its last timed level-two heading."
  (interactive)
  (require 'org-journal)
  (find-file (org-journal--get-entry-path))
  (goto-char (point-max))
  (when (re-search-backward
         "^\\*\\* \\(?:TODO \\|NEXT \\|DONE \\|DONT \\)?[0-9]\\{2\\}:[0-9]\\{2\\}"
         nil t)
    (org-show-entry)
    (org-show-children)
    (recenter 3)))

(provide 'journal-config)
;;; journal-config.el ends here
