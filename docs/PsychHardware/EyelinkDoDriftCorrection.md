# EyelinkDoDriftCorrection — 시행 전 드리프트 보정 실행

> 📘 원문 번역본: [EyelinkDoDriftCorrection — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkDoDriftCorrection.md)

시행을 시작하기 전에 EyeLink 드리프트 보정(drift correction) 타깃을 제시하고 시선 오프셋을 보정합니다.

## 자주 쓰는 예시

```matlab
success = EyelinkDoDriftCorrection(el, centerX, centerY, 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | `EyelinkInitDefaults`로 생성한 EyeLink 기본값 구조체 | 필수 |
| `x` | 드리프트 보정 타깃의 화면 X 좌표(픽셀) | 화면 중앙 X |
| `y` | 드리프트 보정 타깃의 화면 Y 좌표(픽셀) | 화면 중앙 Y |
| `draw` | 타깃을 화면에 직접 그릴지 여부(`1`=그리기, `0`=생략) | 기본값 사용 |
| `allowsetup` | `ESC` 키로 트래커 설정 모드 재진입 허용 여부 | 기본값 사용 |
| `success` *(반환)* | 드리프트 보정 완료 상태 | — |

## 주의할 점

- 보정 중 `ESC` 키로 트래커 셋업에 들어가면 화면에 미리 그려 둔 자극 그래픽이 지워질 수 있으므로, 복귀 후 자극을 다시 그립니다.
- `el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback`이 `PsychEyelinkDispatchCallback`이면 내부에서 `Snd()`로 피드백 음을 재생합니다. 같은 스크립트에서 `PsychPortAudio`를 함께 쓸 때는 `Snd` 도움말의 상호 운용 안내나 `SR-ResearchDemos` 방식을 따릅니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkDoDriftCorrection](https://psychtoolbox.org/docs/EyelinkDoDriftCorrection) · 확인: 2026-12-25 · 관련: [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [EyelinkInitDefaults](EyelinkInitDefaults.md), [Eyelink('DriftCorrStart')](Eyelink-DriftCorrStart.md), [Snd](../PsychBasic/Snd.md), [SR-ResearchDemos](SR-ResearchDemos.md)</sub>
