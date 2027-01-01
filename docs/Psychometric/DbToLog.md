# DbToLog — 데시벨(dB)을 상용로그 단위로 변환

> 📘 원문 번역본: [DbToLog — 원문 충실 번역](../../docs-full-ko/Psychometric/DbToLog.md)

데시벨(dB) 값을 20으로 나누어 상용로그(`log10`) 단위로 변환합니다.

## 자주 쓰는 예시

```matlab
% -20 dB를 상용로그 단위(-1.0)로 변환
logUnits = DbToLog(-20);
% 선형 진폭 비율로 환산 (0.1)
ampRatio = 10 .^ logUnits;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dbUnits` | 데시벨(dB) 단위의 스칼라, 벡터 또는 행렬 | 생략 불가 |

반환값 `logUnits`는 `dbUnits / 20`으로 계산한 상용로그 단위 배열입니다.

## 주의할 점

- 진폭(대비·음압 등) 기준인 **20 dB/decade** 규칙(`dbUnits / 20`)을 사용합니다. 에너지·전력 기준(10 dB/decade) 변환이 필요하면 직접 `dbUnits / 10`을 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/DbToLog](https://psychtoolbox.org/docs/DbToLog) · 확인: 2026-12-26 · 관련: [LogToDb](LogToDb.md)</sub>
