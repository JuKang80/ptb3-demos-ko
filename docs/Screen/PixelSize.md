# Screen('PixelSize') — 현재 픽셀 색 깊이 조회

> 📘 원문 번역본: [Screen('PixelSize') — 원문 충실 번역](../../docs-full-ko/Screen/PixelSize.md)

지정한 화면 또는 창 `windowPtrOrScreenNumber`의 현재 픽셀당 색 깊이(`pixelSize`, 비트 단위)를 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
colorDepthBits = Screen('PixelSize', screenNumber);   % 화면의 현재 색 깊이(bpp) 조회
windowDepthBits = Screen('PixelSize', window);        % 열린 창의 현재 색 깊이(bpp) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 현재 색 깊이를 조회할 창 핸들 또는 화면 번호 | 생략 불가 |

## 주의할 점

- 여기서 `pixelSize`는 픽셀의 물리적·공간적 크기가 아니라 픽셀당 비트 수인 색 깊이(`bpp`, bits per pixel)를 뜻합니다.
- 화면의 물리 크기(mm)는 `Screen('DisplaySize')`, 픽셀 해상도는 `Screen('Rect')`나 `Screen('WindowSize')`로 조회합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PixelSize](https://psychtoolbox.org/docs/Screen-PixelSize) · 확인: 2026-12-24 · 관련: [PixelSizes](PixelSizes.md), [Resolution](Resolution.md), [Resolutions](Resolutions.md)</sub>
