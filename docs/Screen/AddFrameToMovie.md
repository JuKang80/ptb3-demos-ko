# Screen('AddFrameToMovie') — 창·텍스처 화면을 동영상 프레임으로 추가

> 📘 원문 번역본: [Screen('AddFrameToMovie') — 원문 충실 번역](../../docs-full-ko/Screen/AddFrameToMovie.md)

온스크린 창, 오프스크린 창 또는 텍스처에서 이미지를 읽어 동영상의 새 비디오 프레임으로 추가합니다.

## 자주 쓰는 예시

```matlab
Screen('AddFrameToMovie', win);                                % 기본 동영상에 frontBuffer 추가
Screen('AddFrameToMovie', win, [], 'backBuffer', moviePtr, 1); % 지정 동영상에 backBuffer 추가
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 이미지를 읽어올 온스크린 창, 오프스크린 창 또는 텍스처 핸들 | 생략 불가 |
| `rect` | 읽어올 사각형 영역 (좌상단 좌표만 반영, 크기는 `CreateMovie`에서 고정) | 창 전체 |
| `bufferName` | 온스크린 창에서 읽을 버퍼 이름 (`'frontBuffer'`, `'backBuffer'`, `'drawBuffer'`, 스테레오 버퍼, `'aux0Buffer'`~`'aux3Buffer'`) | `'frontBuffer'` (오프스크린·텍스처는 무시) |
| `moviePtr` | 프레임을 추가할 대상 동영상 핸들 | `0` (처음 생성한 동영상) |
| `frameduration` | 추가 프레임의 표시 지속 시간 (동영상 프레임 간격 단위, `frameduration / frameRate`초) | `1` |

## 주의할 점

- `Screen('AsyncFlipBegin')`이 진행 중인 온스크린 창에서는 호출할 수 없습니다. 진행 중인 동안 다른 창이나 텍스처를 읽는 것도 성능 저하가 크므로 권장하지 않습니다.
- `rect`는 좌상단 꼭짓점만 반영하고 우하단·너비·높이는 무시합니다. 읽어올 영역은 창 내부에 완전히 포함되어야 하며, 채널 수(1/3/4채널)와 비트 깊이(8/16비트)는 `CreateMovie` 시 고정됩니다.
- 영상 처리 파이프라인 활성 시 `'frontBuffer'`·`'backBuffer'`는 후처리가 적용된 최종 이미지를 반환하며, `'backBuffer'`는 `Flip`·`DrawingFinished` 이후 조회해야 최신 내용을 얻습니다. OpenGL-ES는 `'backBuffer'`·`'drawBuffer'`(8비트 RGB/RGBA)만 지원하고, 자체 프레임 순차 스테레오의 `'front*Buffer'`는 좌우가 뒤바뀔 수 있으며 `'aux0Buffer'`~`'aux3Buffer'`는 디버깅 전용이라 오용 시 충돌합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-AddFrameToMovie](https://psychtoolbox.org/docs/Screen-AddFrameToMovie) · 확인: 2026-12-24 · 관련: [CreateMovie](CreateMovie.md), [FinalizeMovie](FinalizeMovie.md), [CopyWindow](CopyWindow.md), [PutImage](PutImage.md)</sub>
