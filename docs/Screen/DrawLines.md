# Screen('DrawLines') — 여러 선분을 한 번에 빠르게 그리기

> 📘 원문 번역본: [Screen('DrawLines') — 원문 충실 번역](../../docs-full-ko/Screen/DrawLines.md)

시작점·끝점 좌표 쌍 행렬 `xy`로 여러 선분을 한 번의 호출로 빠르게 그립니다. `xy`를 생략하고 `windowPtr`만 넘기면 선을 그리지 않고 하드웨어의 선 두께 한계만 조회합니다.

## 자주 쓰는 예시

```matlab
fixationCoords = [-20 20 0 0; 0 0 -20 20];
Screen('DrawLines', window, fixationCoords, 3, [255 255 255], [centerX centerY], 2);
[minSmooth, maxSmooth, minAliased, maxAliased] = Screen('DrawLines', window);  % 선 두께 한계 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 선분을 그릴 대상 창 핸들 | 생략 불가 |
| `xy` | `center` 기준 선분 좌표 (`2행 × 2N열` 행렬, 연속한 두 열이 한 선분의 시작·끝점) | 선 두께 한계만 조회 |
| `width` | 선 두께(픽셀). 전체 공통 스칼라 또는 선분별 두께 벡터 | `1` |
| `colors` | 단일 색상 또는 꼭짓점별 RGB/RGBA 색상 (`3행 × 2N열` / `4행 × 2N열` 행렬) | 흰색 (`white`) |
| `center` | 좌표 기준점(원점 오프셋) | `[0 0]` |
| `smooth` | 안티앨리어싱 모드 (`0`: 없음, `1`: 스무딩, `2`: 고품질 스무딩) | `0` |
| `lenient` | `1`이면 선 두께 유효성 검사를 건너뛰어 하드웨어 보고 상한 초과 두께를 시도 | 검사 수행 |

선택 반환값 `[minSmoothLineWidth, maxSmoothLineWidth, minAliasedLineWidth, maxAliasedLineWidth]`로 스무딩 선과 비안티앨리어싱 선의 최소·최대 허용 두께를 돌려줍니다.

## 주의할 점

- 스무딩(`smooth = 1` 또는 `2`)을 사용할 때는 반드시 `Screen('BlendFunction')`으로 적절한 알파 블렌딩을 먼저 설정해야 합니다.
- `colors`를 행렬로 넘길 때 각 열은 선분 단위가 아니라 `xy`의 각 시작점·끝점 꼭짓점에 대응합니다. 시작점과 끝점에 서로 다른 색을 지정하면 선을 따라 선형 보간 그라데이션이 그려집니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawLines](https://psychtoolbox.org/docs/Screen-DrawLines) · 확인: 2026-12-22 · 관련: [BlendFunction](BlendFunction.md), [DrawLine](DrawLine.md)</sub>
