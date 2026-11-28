# Neomacs 0.0.21 validation — 2026-11-28

- [Upstream v0.0.21](https://github.com/eval-exec/neomacs/releases/tag/v0.0.21), Linux x86_64 AppImage via `appimage-run` on NixOS. Local SHA-256 matched `SHA256SUMS` and the GitHub asset digest: `5068704fbb4360d6d4343f327208aa236e0faea3e2b0c14625e6148f87364b56`.
- `./run.sh check-all` with 0.0.21 selected: GNU Emacs 31.1 and Neomacs 0.0.21 both exited 0, loaded the expected profile, had empty Emacs `*Warnings*`, no minibuffer prompt, and bound `<f1>` to `casual-editkit-main-tmenu`. Neomacs logged separate font parser warnings for WOFF2 and compressed PCF files; this is not a visual font check.
- Existing package sources and bytecode were retained. An isolated copy passed startup; a fresh `-Q --batch` process loaded the existing `casual-editkit.elc` and `gptel-rewrite.elc`. This is not a fresh-compiler or full package audit.

## Hybrid graphics

On a laptop with Intel Arc and an RTX 4060 Laptop GPU, separate `-Q` Xvfb runs with and without NixOS `nvidia-offload` both reached the idle probe and exited 0. Both renderer logs reported:

```text
wgpu adapter: NVIDIA GeForce RTX 4060 Laptop GPU (vendor=10de, device=28a0, type=DiscreteGpu, backend=Vulkan, driver=NVIDIA, driver_info=595.71.05)
applying render-quality policy adapter_class=Hardware quality_mode=Full
```

No offload override was needed on the virtual display, so the shared launcher does not force it. The real desktop was not used. To identify the adapter there, run the following and look for `wgpu adapter:` in the terminal output:

```bash
RUST_LOG='warn,neomacs_display_runtime::render_thread::bootstrap=info,neomacs_renderer_wgpu::renderer::glyphs=off' NEOMACS_VERSION=0.0.21 ./run.sh neo
```

## Real-display regression report

A Cyborg desktop session on v0.0.21 logged consecutive rejected presentations (`LayoutConvergenceError`, 12/12 retries, `LogicalInputsChanged`, `DisplayWindowId(3)`). The same excerpt also contains a command-loop `wrong-type-argument (window-live-p #<frame F2 …>)`. This is not a clean desktop pass. The triggering action, Lisp backtrace and relationship between the two errors are not yet known.

An isolated startup comparison on Xvfb, with no window manager or key input, reproduced the same layout signature on **3/3** v0.0.21 profile starts (one rejection per run, presentation 2, `DisplayWindowId(3)`), versus **0/3** on v0.0.20 with the same profile and package copy. A `-Q` control on each version logged no rejection. All eight processes exited 0. This establishes a profile-dependent startup regression that the boot gate misses, not a reproduction of the desktop error stream or the `window-live-p` condition.

Upstream reports [#828](https://github.com/eval-exec/neomacs/issues/828#issuecomment-7134561129) and [#836](https://github.com/eval-exec/neomacs/issues/836#issuecomment-7136476405) have the same layout error signature on v0.0.21. The upstream fix for those reproductions is on `main` (`1f41b00ef8`, regression test `470f604c88`), planned for v0.0.22, not included in v0.0.21. The shared signature is a lead, not proof that this profile hits that exact bug or that it explains the `window-live-p` error.

The v0.0.20 AppImage was installed alongside v0.0.21 and its SHA-256 matched the release asset digest. It passed the Xvfb boot check in an isolated profile copy (empty `*Warnings*` and expected Casual `<f1>` binding). The launcher keeps v0.0.20 as its default AppImage.

Desktop adoption is deferred until the next release with the upstream fix. Then rerun both the startup check and the layout-log comparison before manual real-display verification (Korean composition, CJK fonts, Casual `<f1>`, and EMMS).
