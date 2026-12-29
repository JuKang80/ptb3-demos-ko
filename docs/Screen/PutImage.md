# Screen('PutImage') — 이미지 행렬을 창에 직접 복사

> 📘 원문 번역본: [Screen('PutImage') — 원문 충실 번역](../../docs-full-ko/Screen/PutImage.md)

이미지 행렬 `imageArray`를 지정한 창 `windowPtr`에 직접 복사해 그립니다.

## 자주 쓰는 예시

```matlab
Screen('PutImage', window, imageMatrix);                  % 창 중앙에 원본 크기로 이미지 복사
Screen('PutImage', window, imageMatrix, destinationRect); % 지정한 사각형 크기에 맞춰 스케일링 복사
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 이미지를 복사해 넣을 대상 창 핸들 | 생략 불가 |
| `imageArray` | 복사할 이미지 행렬 (휘도, RGB 또는 RGBA; `uint8` 또는 `double`) | 생략 불가 |
| `rect` | 이미지를 배치할 창 좌표계 사각형 `[left top right bottom]` (크기가 다르면 스케일링) | 창 중앙에 원본 크기로 배치 |

## 주의할 점

- `Screen('PutImage')`는 매우 느리고 유연성이 떨어집니다. 실무에서는 `Screen('MakeTexture')`와 `Screen('DrawTexture')` 조합을 권장합니다.
- OpenGL-ES 임베디드 그래픽 하드웨어에서는 지원하지 않으며 앞으로도 지원 계획이 없습니다.
- 픽셀 방향은 MATLAB 명령 창 출력과 동일하게 첫 픽셀이 좌측 상단이고 행이 가로 방향이며, `double`보다 `uint8` 자료형이 더 빠릅니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PutImage](https://psychtoolbox.org/docs/Screen-PutImage) · 확인: 2026-12-23 · 관련: [GetImage](GetImage.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), [DrawTextures](DrawTextures.md)</sub>
