# Screen('ConstrainCursor') — 마우스 커서를 창 내부 영역으로 제한

> 📘 원문 번역본: [Screen('ConstrainCursor') — 원문 충실 번역](../../docs-full-ko/Screen/ConstrainCursor.md)

지정한 온스크린 창 내부의 특정 사각형 영역이나 창 전체로 마우스 커서 이동을 제한하거나, 설정된 제한을 해제합니다.

## 자주 쓰는 예시

```matlab
Screen('ConstrainCursor', win, 1);       % 온스크린 창 전체로 커서 제한
Screen('ConstrainCursor', win, 1, rect); % 창 로컬 좌표 rect 내부로 커서 제한
Screen('ConstrainCursor', win, 0);       % 해당 창의 커서 제한 모두 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowIndex` | 커서를 제한하거나 해제할 온스크린 창 핸들 | 생략 불가 |
| `addConstraint` | `1`이면 제약 추가, `0`이면 제약 해제 | 생략 불가 |
| `rect` | 창 로컬 좌표계로 지정한 사각형 영역 | `1`일 때 창 전체 제한, `0`일 때 해당 창 모든 제약 해제 |

## 주의할 점

- Apple macOS에서는 운영체제 한계로 지원하지 않습니다. 일부 용도는 `help SetMouse`의 `detachFromMouse` 옵션으로 우회할 수 있습니다.
- MS-Windows는 창 개수와 무관하게 전역 단일 사각형 1개만 지원하며 `ALT+TAB`으로 해제됩니다. Linux/X11은 최대 1024개 영역과 빈 `rect` 수평·수직 경계선(미로 구현 등)을 지원하지만, 향후 Wayland에서는 경계선 미지원 및 동작 차이로 이식성이 깨집니다.
- 제약이 걸린 창을 닫거나(`Screen('Close')`·`Screen('CloseAll')`·`sca`) 제어된 오류로 중단하면 제약이 자동 해제되며, Linux에서는 MATLAB/Octave 종료·강제 종료·크래시 시에도 해제됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ConstrainCursor](https://psychtoolbox.org/docs/Screen-ConstrainCursor) · 확인: 2026-12-25 · 관련: [Close](Close.md), [CloseAll](CloseAll.md), [SetMouse](../PsychBasic/SetMouse.md), [sca](../PsychOneliners/sca.md)</sub>
