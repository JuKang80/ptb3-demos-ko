# Screen('OpenOffscreenWindow') — 오프스크린 그리기 창 생성

> 📘 원문 번역본: [Screen('OpenOffscreenWindow') — 원문 충실 번역](../../docs-full-ko/Screen/OpenOffscreenWindow.md)

화면에 보이지 않는 캔버스처럼 `Screen` 명령으로 그린 뒤 텍스처로 활용할 수 있는 오프스크린 창을 생성합니다.

## 자주 쓰는 예시

```matlab
[offscreenWindow, offscreenRect] = Screen('OpenOffscreenWindow', window, [128 128 128], [0 0 400 400]);
Screen('FillOval', offscreenWindow, [255 0 0], [50 50 350 350]);
Screen('DrawTexture', window, offscreenWindow);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 기준 온스크린 창 핸들, 열린 창이 있는 화면 번호(`>= 0`), 또는 화면 없음(`-1`) | 생략 불가 |
| `color` | 초기 배경색 (스칼라, `[r g b]`, `[r g b a]`) | 흰색 (`white`) |
| `rect` | 오프스크린 창 크기 (최소 `1`픽셀 이상; 생성된 창은 항상 좌상단 원점 좌표계 사용) | 대상 창/화면 전체 (`-1`이면 주 화면 크기) |
| `pixelSize` | 픽셀당 비트 깊이 (`8`/`16`/`24`/`32`, 이미징 파이프라인 활성 시 RGBA `64`/`128`비트 부동소수점 추가 지원) | 대상 깊이 (`-1`·`0`·`[]`는 `32`) |
| `specialFlags` | `1`: `GL_TEXTURE_2D` 생성, `2`: 고정밀 그리기, `8`: 자동 밉맵 끔, `32`: 인자 없는 `Screen('Close')` 자동 닫힘 방지 | `0` |
| `multiSample` | 안티앨리어싱 픽셀당 표본 수 (이미징 파이프라인 활성 시에만 적용, 비활성 시 무시) | `0` (미적용) |

반환값 `[windowPtr, rect]`는 생성된 오프스크린 창 핸들과 사각형 영역입니다.

## 주의할 점

- 이미 만들어 둔 MATLAB 이미지 행렬을 빠르게 표시할 목적이라면 오프스크린 창보다 `Screen('MakeTexture')`가 훨씬 빠릅니다.
- `multiSample > 0`으로 만든 안티앨리어싱 오프스크린 창은 `Screen('DrawTexture')`나 `Screen('TransformTexture')`에 직접 쓸 수 없으므로, 같은 크기·형식의 일반 오프스크린 창을 만든 뒤 `Screen('CopyWindow')`로 복사해 변환합니다.
- 오프스크린 창은 MATLAB의 `close` 명령으로 닫히지 않으므로 반드시 `Screen('Close', offscreenWindow)`이나 `Screen('CloseAll')`로 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-OpenOffscreenWindow](https://psychtoolbox.org/docs/Screen-OpenOffscreenWindow) · 확인: 2026-12-23 · 관련: [OpenWindow](OpenWindow.md), [MakeTexture](MakeTexture.md), [CopyWindow](CopyWindow.md), [Close](Close.md)</sub>
