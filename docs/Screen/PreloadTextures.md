# Screen('PreloadTextures') — 텍스처를 VRAM에 미리 올리기

> 📘 원문 번역본: [Screen('PreloadTextures') — 원문 충실 번역](../../docs-full-ko/Screen/PreloadTextures.md)

빠른 그리기를 위해 텍스처를 그래픽 하드웨어의 고속 VRAM에 미리 업로드하고, 전체 성공 여부 `resident`와 개별 결과 `texidresident`를 반환합니다.

## 자주 쓰는 예시

```matlab
isAllResident = Screen('PreloadTextures', window);                                   % 모든 텍스처를 VRAM에 프리로드
[isAllResident, perTextureResident] = Screen('PreloadTextures', window, textureIds); % 지정한 텍스처만 프리로드
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스처를 미리 올릴 대상 온스크린 창 핸들 | 생략 불가 |
| `texids` | VRAM에 프리로드할 텍스처 핸들 벡터 | 현재 생성된 모든 텍스처 대상 |

반환값 `[resident, texidresident]`:
- `resident`: 요청한 모든 텍스처를 VRAM에 올렸으면 `1`을 반환합니다.
- `texidresident`: 개별 텍스처마다 프리로드 성공 여부를 담은 벡터입니다.

## 주의할 점

- 시행(trial) 시작 전에 미리 호출해 두면 실제 그리기 시점의 업로드 지연을 줄여 자극 제시 타이밍을 안정화할 수 있습니다.
- 그래픽 하드웨어의 여유 VRAM 메모리가 부족하면 프리로드가 실패할 수 있으므로 반환값으로 성공 여부를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-PreloadTextures](https://psychtoolbox.org/docs/Screen-PreloadTextures) · 확인: 2026-12-24 · 관련: [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md), [GetMovieImage](GetMovieImage.md)</sub>
