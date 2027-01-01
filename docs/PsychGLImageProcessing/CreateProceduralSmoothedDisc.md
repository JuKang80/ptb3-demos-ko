# CreateProceduralSmoothedDisc — 경계가 부드러운 원판 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralSmoothedDisc — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralSmoothedDisc.md)

가장자리가 부드럽게 처리된 원판(smoothed disc) 자극 또는 반전 마스크를 GPU에서 빠르게 그리는 프로시저럴 텍스처를 생성합니다.

## 자주 쓰는 예시

```matlab
[discid, discrect] = CreateProceduralSmoothedDisc(win, 200, 200, [0 0 0 0], 80, 15, 1, 1);
Screen('DrawTexture', win, discid, [], dstRect, [], [], [], [1 1 1 1]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width`, `height` | 원판 지지 영역의 최대 크기 (픽셀) | 생략 불가 |
| `backgroundColorOffset` | 최종 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |
| `radius` | 원형 개구부 반지름 (픽셀; 기본 동작은 `width` 기준) | `inf` |
| `sigma` | 원판 경계 스무딩 폭 (픽셀) | `11` |
| `useAlpha` | 스무딩 적용 채널 (`0`: 색상 채널, `1`: 알파 채널) | `1` |
| `method` | 감쇠 함수 (`0`: cosine, `1`: smoothstep, `2`: 반전 smoothstep 마스크) | `1` |

반환값 `[discid, discrect]`는 `Screen('DrawTexture(s)')`에 전달할 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- `method=2`를 지정하면 smoothstep이 반전되어 가운데가 뚫린 마스크 형태로 활용할 수 있습니다([ProceduralSmoothedDiscMaskDemo](../PsychDemos/ProceduralSmoothedDiscMaskDemo.md) 참고).
- `useAlpha=1`(기본값)로 알파 채널 스무딩을 사용할 때는 창에 적절한 `Screen('BlendFunction')` 알파 블렌딩이 설정되어 있어야 합니다.
- `width`×`height`가 너무 작으면 원판 가장자리가 잘리고, 과도하게 크면 렌더링 속도가 느려집니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralSmoothedDisc](https://psychtoolbox.org/docs/CreateProceduralSmoothedDisc) · 확인: 2026-12-26 · 관련: [ProceduralSmoothedDiscsDemo](../PsychDemos/ProceduralSmoothedDiscsDemo.md), [ProceduralSmoothedDiscMaskDemo](../PsychDemos/ProceduralSmoothedDiscMaskDemo.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
