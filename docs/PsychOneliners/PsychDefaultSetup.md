# PsychDefaultSetup — PTB-3 실험 스크립트 기본 환경 일괄 초기화

> 📘 원문 번역본: [PsychDefaultSetup — 원문 충실 번역](../../docs-full-ko/PsychOneliners/PsychDefaultSetup.md)

지정한 `featureLevel`에 따라 `AssertOpenGL`, `KbName('UnifyKeyNames')`, 정규화 색상 범위(`0.0`~`1.0`) 설정 등 실험 스크립트 시작 시 필요한 기본 초기화를 한 번에 수행합니다.

## 자주 쓰는 예시

```matlab
PsychDefaultSetup(2);
screenNumber = max(Screen('Screens'));
[window, windowRect] = PsychImaging('OpenWindow', screenNumber, 0.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `featureLevel` | 초기화 수준 (`0`: `AssertOpenGL`, `1`: `0` + `KbName('UnifyKeyNames')`, `2`: `1` + `PsychImaging('OpenWindow')` 시 `0.0`~`1.0` 색상 범위 자동 적용) | 필수 |

## 주의할 점

- 스크립트 최상단에서 호출해야 이후 실행되는 모든 Psychtoolbox 명령에 설정이 일관되게 반영됩니다.
- `featureLevel = 2`는 색상 입력 범위(`0.0`~`1.0`)만 통일할 뿐 **색상 정밀도 자체를 높이지 않으므로**, 부동소수점·고정밀 프레임버퍼가 필요하면 `PsychImaging` 옵션을 별도로 요청해야 합니다.
- `featureLevel = 2`의 정규화 색상 범위 자동 적용은 `PsychImaging('OpenWindow', ...)` 호출에 연동되므로, `Screen('OpenWindow', ...)`를 직접 사용할 때는 `WhiteIndex`/`BlackIndex` 반환값과 색상 범위를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDefaultSetup](https://psychtoolbox.org/docs/PsychDefaultSetup) · 확인: 2026-12-26 · 관련: [AssertOpenGL](../PsychBasic/AssertOpenGL.md), [KbName](../PsychBasic/KbName.md), [PsychImaging](../PsychImaging.md), [ColorRange](../Screen/ColorRange.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
