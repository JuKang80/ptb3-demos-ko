# PsychEyelinkDispatchCallback — EyeLink Core Graphics 콜백 구현

> 📘 원문 번역본: [PsychEyelinkDispatchCallback — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychEyelinkDispatchCallback.md)

EyeLink 카메라 설정 중 눈 이미지 스트리밍, 캘리브레이션·검증·드리프트 보정 타깃 표시, 피드백 사운드 재생, Host PC로의 키 입력 전달을 처리하는 Core Graphics 콜백 함수입니다.

## 자주 쓰는 예시

```matlab
window = Screen('OpenWindow', screenNumber, 128);
el = EyelinkInitDefaults(window);
PsychEyelinkDispatchCallback(el);
Eyelink('Initialize', 'PsychEyelinkDispatchCallback');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `callArgs` | 초기화 시에는 `EyelinkInitDefaults`가 반환한 `el` 구조체, 실행 중에는 `Eyelink` MEX가 전달하는 콜백 인자 | 필수 |
| `rc` *(반환)* | 콜백 처리 결과 코드(`Eyelink` MEX 내부 반환용) | — |

## 주의할 점

- 보통 `EyelinkInitDefaults(window)` 안에서 자동으로 호출·설정되므로, `el` 구조체 설정을 직접 수정한 뒤 반영할 때만 다시 호출합니다.
- 카메라 이미지를 화면에 스트리밍하려면 이 함수를 콜백으로 등록해 `Eyelink('Initialize', ...)`를 호출한 뒤 `Eyelink('StartSetup', 1)`을 실행하고 PTB 컴퓨터에서 `Return` 키를 누릅니다.
- 2025년 이후 버전은 Vulkan 백엔드와 Apple Silicon macOS에서의 충돌을 막기 위해 중첩 헬퍼 함수 없이 구현되어 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychEyelinkDispatchCallback](https://psychtoolbox.org/docs/PsychEyelinkDispatchCallback) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [EyelinkInitDefaults](EyelinkInitDefaults.md), [EyelinkToolbox](EyelinkToolbox.md)</sub>
