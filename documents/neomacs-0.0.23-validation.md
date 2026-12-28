# Neomacs 0.0.23 validation — 2026-12-28

The Linux x86_64 AppImage from [upstream v0.0.23](https://github.com/eval-exec/neomacs/releases/tag/v0.0.23) matched both the GitHub release asset digest and the entry in the release's `SHA256SUMS`: `2bd88de8d9eb7048b0d05f0b769c31fff4f63d0c4af9822000c31642e012d5a4`. Tested via `appimage-run` on Cyborg/NixOS.

## Isolated Xvfb startup and Casual

Ran the GNU baseline first, then Neomacs with the same profile and copies of the existing package trees. The startup gate used throwaway HOME/XDG directories, no window manager, and no input; it exited without running `kill-emacs-hook`. The copied launcher retained full logs and GUI process statuses instead of relying on the gate's truncated output. Renderer logs were set to `info`, with only the launcher's existing glyph diagnostic suppression. No packages in the working profile were reinstalled or recompiled.

| Runtime / probe | Passed | `LayoutConvergenceError` | `window-live-p` |
|---|---:|---:|---:|
| GNU Emacs 31.1 startup | 1/1 | 0 | 0 |
| Neomacs 0.0.23 startup | 3/3 | 0 | 0 |
| Neomacs 0.0.23 with an F1 keypress | 1/1 | 0 | 0 |

All startup runs reported the expected `init.el`, empty `*Warnings*`, no minibuffer prompt, and `<f1>` bound to `casual-editkit-main-tmenu`; gate and GUI process statuses were 0. The separate keypress was sent to a private Xvfb window and confirmed that the Casual Transient menu was shown. After the default changed, the uninstrumented `./run.sh check-all` also passed in the isolated copy (`gnu: rc=0`, `neo: rc=0`).

All three Neomacs startup logs recorded the RTX 4060 Laptop GPU / Vulkan (NVIDIA 620.73.04), without forcing PRIME offload. Xvfb still logged X11 selection, XKB, and DRI3 diagnostics. Adapter selection on Xvfb does not establish presentation on the real desktop. See the [0.0.22 report](neomacs-0.0.22-validation.md) for the comparison with the original v0.0.21 startup regression.

## Desktop follow-up and rollback

GLG still needs to check repeated layout errors and `window-live-p` on the real desktop, along with Korean composition, CJK width, Casual, and EMMS. Start with `./run.sh neo`. The prior default is still installed and can be selected with `NEOMACS_VERSION=0.0.22 ./run.sh neo`; `NEOMACS_VERSION=0.0.20 ./run.sh neo` remains the earlier fallback. `./run.sh neo version` confirmed the new default and both overrides.
