# AreaUnderROC — ROC 곡선 아래 면적 계산

> 📘 원문 번역본: [AreaUnderROC — 원문 충실 번역](../../docs-full-ko/Psychometric/AreaUnderROC.md)

ROC 곡선 좌표 행렬을 받아 사다리꼴 적분으로 곡선 아래 면적(AUC)을 계산합니다.

## 자주 쓰는 예시

```matlab
% [적중률(Hit), 오경보율(FA)] 쌍으로 ROC 곡선 면적 계산
ROC = NormalROC(linspace(-3, 3, 21)', 1.5, 1, 0, 1);
area = AreaUnderROC(ROC);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ROC` | 각 행이 `[HitRate, FalseAlarmRate]`로 구성된 `m × 2` 행렬 | 생략 불가 |

반환값 `area`는 `0`~`1` 범위의 ROC 곡선 아래 면적(AUC) 스칼라입니다.

## 주의할 점

- 첫 번째 열을 적중률(세로축), 두 번째 열을 오경보율(가로축)로 해석합니다. 열 순서를 반대로 넣으면 잘못된 면적이 나옵니다.
- 내부에서 오경보율(`ROC(:,2)`) 기준으로 오름차순 정렬하고 양 끝에 `[0, 0]`과 `[1, 1]`을 자동 추가해 적분합니다.

---
<sub>출처: [psychtoolbox.org/docs/AreaUnderROC](https://psychtoolbox.org/docs/AreaUnderROC) · 확인: 2026-12-26 · 관련: [NormalROC](NormalROC.md), [ComputeOptimalBeta](ComputeOptimalBeta.md)</sub>
