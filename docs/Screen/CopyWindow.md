# Screen('CopyWindow') — 창 간 이미지 복사

> 📘 원문 번역본: [Screen('CopyWindow') — 원문 충실 번역](../../docs-full-ko/Screen/CopyWindow.md)

두 창(온스크린 창 또는 오프스크린 창) 사이에서 이미지를 빠르게 복사합니다.

## 자주 쓰는 예시

```matlab
Screen('CopyWindow', offscreenWindow, window);                           % 오프스크린 창 전체를 온스크린 창으로 복사
Screen('CopyWindow', offscreenWindow, window, sourceRect, targetRect);   % 지정한 영역만 잘라 대상 위치에 복사
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `srcWindowPtr` | 이미지를 읽어올 원본 창 핸들 (온스크린 창 또는 오프스크린 창) | 생략 불가 |
| `dstWindowPtr` | 이미지를 붙여 넣을 대상 창 핸들 (온스크린 창 또는 오프스크린 창) | 생략 불가 |
| `srcRect` | 원본 창에서 복사할 사각형 영역 | `srcWindowPtr` 창 전체 |
| `dstRect` | 대상 창에 붙여 넣을 사각형 영역 | `dstWindowPtr` 창 전체 |
| `copyMode` | 구버전 호환용 인자 (현재 구현에서는 무시됨) | 무시됨 |

## 주의할 점

- PTB-2 호환을 위해 유지되는 함수입니다. 고속 이미지 복사·회전·고급 블렌딩이 필요하면 `Screen('MakeTexture')`와 `Screen('DrawTexture')` 조합을 사용합니다.
- 온스크린 창에서는 항상 백 버퍼(영상 처리 파이프라인 활성 시 드로우 버퍼)에서 복사하며, 프론트 버퍼에서는 복사하지 않습니다.
- 구형 그래픽 카드에서는 같은 오프스크린 창끼리의 복사나 온스크린 창 간 복사가 불가하며, 온스크린 창에서 오프스크린 창으로 복사할 때 `srcRect`와 `dstRect`의 크기가 같아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-CopyWindow](https://psychtoolbox.org/docs/Screen-CopyWindow) · 확인: 2026-12-23 · 관련: [PutImage](PutImage.md), [GetImage](GetImage.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md)</sub>
