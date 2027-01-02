# EyelinkDoTrackerSetup — 트래커 카메라 확인·캘리브레이션·검증 실행

> 📘 원문 번역본: [EyelinkDoTrackerSetup — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkDoTrackerSetup.md)

EyeLink 트래커를 설정 모드로 전환해 카메라 영상 확인, 캘리브레이션, 검증(validation), 드리프트 보정을 대화형으로 진행합니다.

## 자주 쓰는 예시

```matlab
el = EyelinkInitDefaults(window);
result = EyelinkDoTrackerSetup(el);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | `EyelinkInitDefaults`로 생성한 EyeLink 기본값 구조체 | 필수 |
| `sendkey` | 바로 진입할 모드 키(`'c'`=캘리브레이션, `'v'`=검증, `'d'`=드리프트 보정, `13` 또는 `el.ENTER_KEY`=카메라 영상) | 기본 설정 화면으로 진입 |
| `result` *(반환)* | 트래커 설정 종료 결과 코드 | — |

## 주의할 점

- 콜백 기반 설정(`el.callback` 정의)을 사용하는 경우에는 `sendkey` 인자가 무시됩니다.
- `el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 기본 콜백(`PsychEyelinkDispatchCallback`)을 쓰면 내부에서 `Snd()`로 비프음을 냅니다. `PsychPortAudio`와 함께 사용할 때는 `Snd` 도움말과 `SR-ResearchDemos`의 오디오 연동 패턴을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkDoTrackerSetup](https://psychtoolbox.org/docs/EyelinkDoTrackerSetup) · 확인: 2026-12-24 · 관련: [EyelinkInitDefaults](EyelinkInitDefaults.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md), [EyelinkUpdateDefaults](EyelinkUpdateDefaults.md), [Snd](../PsychBasic/Snd.md), [SR-ResearchDemos](SR-ResearchDemos.md)</sub>
