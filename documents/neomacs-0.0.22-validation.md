# Neomacs 0.0.22 validation — 2026-12-18

- [Upstream v0.0.22](https://github.com/eval-exec/neomacs/releases/tag/v0.0.22), Linux x86_64 AppImage via `appimage-run` on Cyborg/NixOS. The release asset SHA-256 matched: `4a4b8cc4ae24c2892b7ce157d9949339d1c1fecea7e1ae4f558810b9021b0b7f`.
- The tag contains the upstream redisplay fix `1f41b00ef8` and regression test `470f604c88`; see [the v0.0.21 report](neomacs-0.0.21-validation.md) for the original desktop failure and upstream issues.
- With the new launcher default, `./run.sh check-all` passed on GNU Emacs 31.1 and Neomacs 0.0.22. Both had empty `*Warnings*`, no minibuffer prompt, and `<f1>` bound to `casual-editkit-main-tmenu`.

## Redisplay comparison

Used the same isolated profile and installed package copy for both versions, on Xvfb without a window manager or input. Each run checked the loaded profile and Casual binding, captured the full renderer log, then exited from a three-second timer with `kill-emacs-hook` unbound. Log filtering did not suppress layout errors.

| Neomacs | Starts with `LayoutConvergenceError` | `window-live-p` errors | Exit status |
|---|---:|---:|---|
| 0.0.21 | 3/3 (one rejection each, presentation 2, `DisplayWindowId(3)`) | 0 | all 0 |
| 0.0.22 | 0/3 | 0 | all 0 |

Both versions selected the **RTX 4060 Laptop GPU / Vulkan** (NVIDIA 620.73.04) without forcing PRIME offload. Xvfb still emitted XRandR/DRI3 diagnostics; adapter selection does not prove real-display presentation. A separate v0.0.22 `-Q --batch` process loaded the existing `casual-editkit.elc` and `gptel-rewrite.elc` from the isolated copy; no package sources or bytecode were changed.

The startup regression is no longer reproduced in this comparison. The earlier stream of errors and `window-live-p` exception were observed only on the real desktop, so they still need a real-display check. Start with `./run.sh neo`; the installed fallback is `NEOMACS_VERSION=0.0.20 ./run.sh neo`.
