# Screen('DisplaySize') — 디스플레이 물리 크기(mm) 조회

> 📘 원문 번역본: [Screen('DisplaySize') — 원문 충실 번역](../../docs-full-ko/Screen/DisplaySize.md)

지정한 화면 번호에 연결된 디스플레이의 물리적 너비와 높이를 밀리미터(mm) 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
[displayWidthMm, displayHeightMm] = Screen('DisplaySize', screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ScreenNumber` | 물리적 크기를 조회할 출력 디스플레이의 화면 번호 | 생략 불가 |

반환값 `[width, height]`는 디스플레이가 운영체제에 보고한 물리적 너비·높이(mm)이며, 조회에 실패하면 둘 다 `0`을 반환합니다.

## 주의할 점

- 일반 모니터나 프로젝터가 보고하는 EDID 정보는 실제 크기와 크게 다를 수 있으므로 반환값을 그대로 신뢰하지 않습니다. 시각도 계산 등 정밀한 실험에서는 디스플레이 크기를 직접 실측합니다.
- macOS는 EDID 정보가 없을 때 픽셀 크기에 `2.835 pixels/mm`(`72 DPI`)를 가정해 추정하며, Windows와 Linux의 EDID 누락 시 동작은 보장되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DisplaySize](https://psychtoolbox.org/docs/Screen-DisplaySize) · 확인: 2026-12-24 · 관련: [Resolution](Resolution.md), [ConfigureDisplay](ConfigureDisplay.md), [Rect](Rect.md)</sub>
