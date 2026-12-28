# Screen('DrawLine') — 두 점을 잇는 직선 하나 그리기

> 📘 원문 번역본: [Screen('DrawLine') — 원문 충실 번역](../../docs-full-ko/Screen/DrawLine.md)

지정한 창에 시작점 `(fromH, fromV)`부터 끝점 `(toH, toV)`까지 직선 하나를 그립니다.

## 자주 쓰는 예시

```matlab
Screen('DrawLine', window, [255 255 255], centerX - 20, centerY, centerX + 20, centerY, 2);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 선을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라 또는 `[r g b a]` 벡터) | 검은색 (`black`) |
| `fromH` | 시작점의 수평(`x`) 좌표 | 생략 불가 |
| `fromV` | 시작점의 수직(`y`) 좌표 | 생략 불가 |
| `toH` | 끝점의 수평(`x`) 좌표 | 생략 불가 |
| `toV` | 끝점의 수직(`y`) 좌표 | 생략 불가 |
| `penWidth` | 선 두께 | `1` |

## 주의할 점

- `FillRect`·`FillOval`·`FillPoly`의 기본 색상이 흰색인 것과 달리 `DrawLine`의 `color` 기본값은 검은색(`black`)입니다.
- 여러 선분을 한 번에 그리거나 안티앨리어싱·색상 그라데이션이 필요하면 `Screen('DrawLines')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawLine](https://psychtoolbox.org/docs/Screen-DrawLine) · 확인: 2026-12-23 · 관련: [DrawLines](DrawLines.md)</sub>
