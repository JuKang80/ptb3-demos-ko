# RandSample — 목록에서 무작위 표본 추출 (현 PsychRandSample)

벡터 목록 `list`에서 원소를 복원 추출해 단일 표본 또는 지정한 크기 `dims`의 독립 표본 배열을 반환합니다. 현재 Psychtoolbox-3에서는 MATLAB 내장 함수와의 이름 충돌을 피하기 위해 `PsychRandSample` 이름으로 제공합니다.

## 자주 쓰는 예시

```matlab
picked = PsychRandSample([10, 20, 30, 40]);
noisePatch = PsychRandSample(-1:1, [10, 10]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `list` | 표본을 뽑을 원본 벡터 (`double`, `char`, `cell`, `struct`의 `1 x n` 또는 `n x 1` 벡터) | 필수 |
| `dims` | 반환할 독립 표본 배열의 크기 벡터 (예: `[10, 10]`) | `[1, 1]` (단일 표본) |

## 주의할 점

- 구명칭 `RandSample` 대신 실제 배포 함수인 `PsychRandSample`을 호출해야 하며, 공식 단독 문서도 `/docs/PsychRandSample`에서 제공됩니다.
- `list`는 반드시 1차원 벡터(`1 x n` 또는 `n x 1`)여야 하며 2차원 행렬을 넘기면 오류가 발생합니다.
- 임의 차원 배열에서 복원·비복원 추출하려면 `RandSel`이나 `URandSel`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRandSample](https://psychtoolbox.org/docs/PsychRandSample) (RandSample 단독 404) · 확인: 2026-12-26 · 관련: [Randi](Randi.md), [Sample](Sample.md), [Shuffle](Shuffle.md)</sub>
