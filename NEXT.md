# NEXT.md — neomacs-config (구 ews-config)

> 운영 baseline은 [AGENTS.md](AGENTS.md). 다음 한 걸음만 여기에.
> 문서 언어: `AGENTS.md` / `README.md`는 영어(공개 리포), 이 NEXT는 한국어.

# RAIL — 현재 좌표

- [x] **1. upstream EWS 동기화** (2026-09-26) — 머지 커밋 `66ced42`. 이후 EWS는
      **분기**: 진짜 버그 수정만 cherry-pick (GLG 2026-09-27)
- [x] **2. GNU Emacs 31.1 헤드리스 green** (2026-09-26)
- [x] **3. 리포 재건** (2026-09-26) — GLG GUI 실사용 "잘 된다"
- [x] **4. 이름 변경** (2026-09-27) — GitHub·`origin`·로컬 경로 모두 `neomacs-config`
- [x] **5. Neomacs 커버** (2026-09-27) — 헤드리스 green 양쪽, GLG GUI 판정 "둘 다
      동작은 잘 된다". **Neomacs 검수의 주인은 이 리포** (GLG)
- [ ] **6. 메인 전환 + 범용 샘플화** ← CURRENT: Cyborg에서 0.0.24 실제 화면 검수.
      GLG가 이 리포를 메인으로 쓴다(Casual 기본).
      자리잡으면 GLG 층을 영어로, 사용자 가이드. doomemacs-config는 레퍼런스일 뿐

## NOW

- Current: 0.0.24를 기본값으로 올렸다. [격리 검증](documents/neomacs-0.0.24-validation.md)에서 GNU 기준선, Neomacs 부팅 3/3과 편집 키 통과. 순정 0.0.24도 확인 없이 수정 파일 버퍼를 닫으므로 `SPC b d` 가드는 유지한다.
- 범위: 독립 미니멀 프로파일에서 GNU 기준선 대비 Neomacs 코어 호환·회귀만 검수한다. Doom 지원은 별도이며, 여기서 포팅·기능 이식·검증 범위 확대는 하지 않는다.
- Next: GLG가 `./run.sh neo`로 실제 화면의 연속 레이아웃 오류와 `window-live-p` 재발 여부,
  한글 조합·CJK 폭·`<f1>`·EMMS를 확인한다. 재발하면 직전 조작과 로그를 남기고
  `NEOMACS_VERSION=0.0.23 ./run.sh neo`로 복귀한다(`0.0.22`·`0.0.20`도 보존). 창은 요청 없이 띄우지 않는다.
  같은 실사용에서 which-key 0.4초가 적당한지, `M-e f`의 검색 범위와 주간 저널 두 키,
  `M-u`/`M-v` 스크롤과 저장·버퍼 리더가 손에 맞는지 확인한다. `SPC n j j`는 실제로 기록할 때만 쓴다.
  물리 한영 키가 `S-SPC`/`<Hangul>`/`<Alt_R>`/`<menu>` 중 어떤 이벤트로 전달되는지는 실제 화면에서 확인한다.
- detour 복귀 조건: 세부 GUI 확인 → EWS 불필요 패키지 정리(GLG가 목록을 본다).
- 이전 기준선과 닫힌 변경은 [0.0.20 검증](documents/neomacs-0.0.20-validation.md) 및
  [v2026.10.25](CHANGELOG.md#v20261025--neomacs-0020-fewer-workarounds).
- 메모리 최적화는 현재 blocker 아님(GLG 확인). 필요할 때만 같은 부하의 RSS/PSS +
  `neomacs--heap-layout-stats` 비교. `memory-report` 누적 카운터를 GNU live heap과 비교하지 않는다.

## Neomacs 갈라짐 (0.0.19 관측 + 0.0.20 재검증, GNU 31.1 기준)

upstream 보고는 하지 않는다 (GLG). 우회는 `neomacs.el`에만.

| # | 무엇 | 재현 | 상태 |
|---|---|---|---|
| 1 | `emacs-version`이 `"GNU Emacs 31.1 …"` — 식별 불가 (0.0.13도 동일) | `--batch --eval '(princ (emacs-version))'` | `(fboundp 'neomacs-core-backend)` |
| 2 | org 표 안 링크를 원시 폭으로 정렬 | `-Q`, org 9.8.7: 둘째 행 GNU 13자 / Neomacs 38자 | 버퍼당 1회 경고 |
| 7 | 렌더러 진단 `cursor_glyph_mismatch`가 다시 그릴 때마다 ERROR — `line-spacing`이 있으면 커서(글자 높이)와 cell(줄 간격 포함)이 어긋남. 화면상 문제 없음 | `-Q`, 문자 위 커서: `line-spacing` nil 0건 / 3 → 5초에 7건, `cursor=…9.0x22.0 cell=…9.0x25.0` | `run.sh`가 `RUST_LOG=…glyphs=off` |
| — | 패키지 설치 중 D-Bus panic 2회 관측 (1회 종료, 1회 비치명) | 첫 설치 로그 | 원인 미확정, 재설치 시 재관측 |

- 닫힌 #3–6(D-Bus, named daemon 기동, 바이트코드)은 CHANGELOG·검증 문서로 이관.
  프로파일 daemon/client 통합은 필요가 생기면 별도 검증한다.
- #2는 0.0.20에서도 둘째 행 38자로 재현되어 경고 유지. #7은 재검증하지 않아 suppression 유지.
- 버전 변경 시: 기존 패키지를 바로 삭제하지 말고 소스 버전을 고정한 임시 복사본에서
  재컴파일·새 프로세스 로드를 먼저 비교한다. 선택 패키지가 없는 integration 오류와
  컴파일러 오류를 구분한다. GNU green → Neomacs green 순서 유지.

## 이웃과의 경계 (2026-09-27)

- doomemacs-config 담당자(`20260927T150410-da86cf`)에게 전달 완료: 검수 주인 이관,
  `my/neomacs-p` 항상 nil, `--daemon=NAME` 거부, `~/doomemacs/eln-cache/`(31M) 전부 우리 것.
  그쪽 회신: `neomacs/init.el`을 `fboundp neomacs-core-backend`로, `bin/neomacs.sh`
  `--daemon`/`--kill`은 fail-closed, AGENTS·README에 주인 이관 반영 — **그쪽 미커밋**.
  eln-cache 삭제는 그쪽 판단.
- 담당자 문서: Denote `20260529T084444` (AGENTS.md "Steward note").
  v2026.10.25 컷 보고 갱신은 agent Emacs `server` 소켓 부재로 보류(2026-10-25).
  데몬이 돌아오면 히스토리 + 날짜 현재 보고에 릴리즈 링크·검증 문서·남은 GUI 검수를 추가한다.
  이 리포에서 Doom 설정/데몬을 임의 수정·재시작하지 않는다.

## 다듬을 후보

- 이 프로파일이 예전에 native-compile한 `.eln`이 `~/.config/emacs/eln-cache/`(Doom 쪽)에
  남아 있다. 해는 없고, Doom 것과 섞여 있어 지우지 않았다.
- `.ignore`(GLG): rg 실측 — 리포 안·부모 디렉토리 검색 모두 `.gitignore`가 이미
  `elpa/`·`elfeed/`를 거른다. `.ignore`는 `--no-ignore-vcs`나 git 밖 복사본에서만
  효과가 있고, 그땐 `backups/`·`custom.el`·`elpa-neomacs/`·`eln-cache/`가 샌다.
- `check`는 idle 2초에 보고 — 지연 로드는 안 본다. Casual은 이제 즉시 로드라 잡힌다.
- 맞춤법: `ews-hunspell-dictionaries` = `ko_KR`. 영문 사전은 `nixos-config` 레인 먼저.
- EWS 외부 도구 누락: `ddjvu`, `pdftotext`. `ews.el`의 `if-let` obsolete(31.1).
- `custom.el`의 `package-selected-packages`에 안 쓰는 패키지(undo-fu, webpaste,
  google-translate, casual-suite) 잔존.
- `origin/master`, `origin/oldwin` 옛 브랜치 정리 여부.
