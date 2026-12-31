# PsychDebugWindowConfiguration — 디버깅용 반투명 온스크린 창 설정

> 📘 원문 번역본: [PsychDebugWindowConfiguration — 원문 충실 번역](../../docs-full-ko/PsychOneliners/PsychDebugWindowConfiguration.md)

단일 모니터 환경에서 스크립트를 디버깅할 수 있도록 Psychtoolbox 온스크린 창을 반투명 모드로 전환합니다.

## 자주 쓰는 예시

```matlab
PsychDebugWindowConfiguration(0, 0.5);
[window, windowRect] = Screen('OpenWindow', screenNumber, 0);
% 디버깅 종료 후 명령 창에서 clear Screen 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `opaqueForHID` | `0`: 마우스 클릭이 뒤쪽 GUI로 통과, 양수: 창이 클릭을 가로챔, `-1`: 투명도만 끄고 타이밍 테스트 비활성화 유지 | `0` |
| `opacity` | 온스크린 창 불투명도 (`0.0`~`1.0`) | `0.5` |

## 주의할 점

- **실제 실험 및 타이밍 테스트 사용 금지**: 이 모드에서는 자극 시작 시각(stimulus onset) 타이밍과 타임스탬프가 부정확해지고 그래픽 성능이 떨어지므로 개발·디버깅에만 사용합니다.
- 반드시 `Screen('OpenWindow', ...)` 호출 전에 실행해야 적용되며, 해제할 때는 명령 창에서 `clear Screen` 또는 `clear all`을 실행합니다.
- 합성 창 관리자(compositing window manager)가 활성화된 macOS·Windows·Linux 환경에서 동작하며, 조건에 따라 키보드·마우스 입력이 예상과 다르게 동작할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDebugWindowConfiguration](https://psychtoolbox.org/docs/PsychDebugWindowConfiguration) · 확인: 2026-12-26 · 관련: [OpenWindow](../Screen/OpenWindow.md), [Preference](../Screen/Preference.md), [sca](sca.md)</sub>
