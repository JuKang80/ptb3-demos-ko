# Screen('DrawDots') — 여러 점을 한 번에 빠르게 그리기

> 📘 원문 번역본: [Screen('DrawDots') — 원문 충실 번역](../../docs-full-ko/Screen/DrawDots.md)

좌표 배열 `xy`로 지정한 여러 점을 한 번의 호출로 빠르게 그립니다. `xy`를 생략하고 `windowPtr`만 넘기면 점을 그리지 않고 그래픽 하드웨어의 점 크기 한계만 조회합니다.

## 자주 쓰는 예시

```matlab
dotPositions = [-50 0 50; -30 0 30];
Screen('DrawDots', window, dotPositions, 12, [255 255 255], [centerX centerY], 2);
[minSmooth, maxSmooth, minAliased, maxAliased] = Screen('DrawDots', window);  % 점 크기 한계 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 점을 그릴 대상 창 핸들 | 생략 불가 |
| `xy` | `center` 기준 점 중심 좌표 (`2행 × N열` 행렬) | 점 크기 한계만 조회 |
| `size` | 각 점의 지름(픽셀). 스칼라 또는 점별 크기 벡터 | `1` |
| `color` | 스칼라, `[r g b a]` 벡터, 또는 점별 색상 (`3행 × N열` / `4행 × N열` 행렬) | 검은색 (`black`) |
| `center` | 좌표 기준점(원점 오프셋) | `[0 0]` |
| `dot_type` | 점 형태·렌더링 모드 (`0`: 사각형, `1`: 원형 고속, `2`: 원형 고품질, `3`: 원형 내장 셰이더, `4`: 사각형 셰이더) | `0` |
| `lenient` | `1`이면 점 크기 유효성 검사를 건너뛰어 하드웨어 보고 상한 초과 크기를 시도 | 검사 수행 |

선택 반환값 `[minSmoothPointSize, maxSmoothPointSize, minAliasedPointSize, maxAliasedPointSize]`로 안티앨리어싱 원형 점(`dot_type` `1`·`2`·`3`)과 사각형 점(`0`·`4`)의 최소·최대 허용 지름을 돌려줍니다.

## 주의할 점

- 원형 점(`dot_type` `1`·`2`·`3`)을 쓰려면 `Screen('BlendFunction', window, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA)` 등 적절한 알파 블렌딩을 반드시 먼저 설정해야 합니다.
- 최대 점 크기 상한은 그래픽 카드마다 다르며(흔히 `10` 또는 `63`픽셀), `dot_type` `1`·`2` 미지원 환경에서는 자동으로 `dot_type = 3`(내장 셰이더)으로 전환될 수 있습니다.
- 크기가 서로 다른 사각형 점을 대량으로 그릴 때는 `dot_type = 4`가 더 빠를 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawDots](https://psychtoolbox.org/docs/Screen-DrawDots) · 확인: 2026-12-22 · 관련: [BlendFunction](BlendFunction.md)</sub>
