# Screen('IsOffscreen') — 오프스크린 창 여부 판별

> 📘 원문 번역본: [Screen('IsOffscreen') — 원문 충실 번역](../../docs-full-ko/Screen/IsOffscreen.md)

지정한 창 핸들 `windowPtr`가 오프스크린 창인지 확인해 `1`(예) 또는 `0`(아니오)을 반환합니다.

## 자주 쓰는 예시

```matlab
isOffscreenWindow = Screen(offscreenWindow, 'IsOffscreen');  % 오프스크린 창이면 1, 아니면 0
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 오프스크린 창 여부를 확인할 창 핸들 (공식 시그니처상 첫 번째 인자) | 생략 불가 |

반환값 `isOffscreen`은 지정한 창이 오프스크린 창이면 `1`, 아니면 `0`입니다.

## 주의할 점

- 공식 문서 시그니처는 `Screen(windowPtr, 'IsOffscreen')`처럼 창 핸들을 첫 번째 인자로 두는 구형 호출 순서로 정의되어 있습니다.
- 온스크린 창·오프스크린 창·텍스처 등 창 유형을 세분화해 확인하려면 `Screen('WindowKind')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-IsOffscreen](https://psychtoolbox.org/docs/Screen-IsOffscreen) · 확인: 2026-12-24 · 관련: [WindowKind](WindowKind.md), [OpenOffscreenWindow](OpenOffscreenWindow.md)</sub>
