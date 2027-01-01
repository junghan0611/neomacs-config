# Neomacs 0.0.24 validation — 2027-01-02

The Linux x86_64 AppImage from [upstream v0.0.24](https://github.com/eval-exec/neomacs/releases/tag/v0.0.24) matched the GitHub release asset digest and `SHA256SUMS`: `3e10f5c7e27dce4adae360484b95cee5d6722ea5a1ecf10d11c6688c1c437761`. Tested via `appimage-run` on Cyborg/NixOS.

## Isolated startup and keybindings

GNU Emacs 31.1 ran first, followed by Neomacs 0.0.24. Both used a copy of the profile and package trees with throwaway HOME/XDG directories and an isolated Org root. Startup loaded the expected `init.el`, had empty `*Warnings*` and no minibuffer prompt, and reported the Casual `<f1>` binding. No packages in the working profile were changed. After changing the default, the uninstrumented `./run.sh check-all` also passed in the isolated profile (`gnu: rc=0`, `neo: rc=0`).

| Full-log probes | Passed | `LayoutConvergenceError` | `window-live-p` |
|---|---:|---:|---:|
| GNU Emacs 31.1 startup, no input | 1/1 | 0 | 0 |
| Neomacs 0.0.24 startup, no input | 3/3 | 0 | 0 |
| Neomacs 0.0.24 interactive Xvfb probes | 2/2 | 0 | 0 |

All three no-input Neomacs starts selected the RTX 4060 Laptop GPU / Vulkan (NVIDIA 620.73.04). The complete process logs included renderer diagnostics; only the profile's existing cursor-glyph filter was retained. Xvfb still logged display/driver diagnostics. Neither adapter selection nor a clean startup regression scan establishes real-desktop presentation. See the [0.0.23 report](neomacs-0.0.23-validation.md) for the previous baseline.

The interactive probes opened Casual with F1 and used `M-e f` to find and open an isolated Denote note. They exercised the journal leader keys against a fixture, including the Monday-based weekly path at year rollover, dated headings, and unsaved entry creation. They also saved a temporary file, switched buffers, and checked both answers to the modified-file close prompt. Synthetic `S-SPC`, `<Hangul>`, `<Alt_R>`, and `<menu>` events preserved insert-state toggling and cursor changes, normal-state guards, and literal insert spaces, with `context-menu-mode` both on and off. This does not verify physical-key delivery or Hangul composition.

## Modified-file close and rollback

A separate stock `-Q` Xvfb comparison invoked the built-in `kill-current-buffer` on the same modified-file fixture in 0.0.23 and 0.0.24. In both versions there was no prompt and the buffer was no longer live; the on-disk contents stayed unchanged. The existing Neomacs-only `SPC b d` confirmation remains in place. With the profile loaded, declining left a live, modified buffer and confirming closed it without saving the edits. The GNU binding was unchanged.

Real-desktop layout and fonts, physical keys, Hangul composition, and EMMS remain manual checks. If needed, use `NEOMACS_VERSION=0.0.23 ./run.sh neo`; 0.0.22 and 0.0.20 remain earlier fallbacks. `./run.sh neo version` confirmed the new default and all three overrides.
