# EyelinkLegacyDoTrackerSetup — 구형 트래커 설정 함수 (deprecated)

> 📘 원문 번역본: [EyelinkLegacyDoTrackerSetup — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkLegacyDoTrackerSetup.md)

사용 중단(deprecated)되어 더 이상 유지보수되지 않는 구형 EyeLink 트래커 설정 함수입니다.

## 자주 쓰는 예시

```matlab
% 구형 EyelinkLegacyDoTrackerSetup 대신 표준 함수를 사용합니다.
result = EyelinkDoTrackerSetup(el);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | `EyelinkInitDefaults`로 생성한 EyeLink 기본값 구조체 | 필수 |
| `sendkey` | 진입 모드 키(`'c'`=캘리브레이션, `'v'`=검증, `'d'`=드리프트 보정, `13`/`el.ENTER_KEY`=카메라 영상; `el.callback` 사용 시 무시) | 기본 설정 화면으로 진입 |
| `result` *(반환)* | 설정 종료 결과 코드 | — |

## 주의할 점

- 신규 및 기존 코드 모두 현대적인 대안인 `EyelinkDoTrackerSetup`으로 교체하는 것이 권장됩니다.
- `el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 기본 콜백을 쓰면 내부에서 `Beeper()`와 `Snd()`로 청각 피드백 음을 재생하므로, `PsychPortAudio`와 함께 쓸 때는 `Snd` 도움말을 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkLegacyDoTrackerSetup](https://psychtoolbox.org/docs/EyelinkLegacyDoTrackerSetup) · 확인: 2026-12-24 · 관련: [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [EyelinkBasicLegacy](EyelinkBasicLegacy.md), [Snd](../PsychBasic/Snd.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
