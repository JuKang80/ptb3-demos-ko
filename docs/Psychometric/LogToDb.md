# LogToDb — 상용로그 단위를 데시벨(dB)로 변환

> 📘 원문 번역본: [LogToDb — 원문 충실 번역](../../docs-full-ko/Psychometric/LogToDb.md)

상용로그(`log10`) 단위 값에 20을 곱해 데시벨(dB) 단위로 변환합니다.

## 자주 쓰는 예시

```matlab
% 대비 0.1의 상용로그 값(-1.0)을 -20 dB로 변환
dbUnits = LogToDb(log10(0.1));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `logUnits` | 상용로그(`log10`) 단위의 스칼라, 벡터 또는 행렬 | 생략 불가 |

반환값 `dbUnits`는 `logUnits * 20`으로 계산한 데시벨(dB) 배열입니다.

## 주의할 점

- 진폭(대비·음압 등) 기준인 **20 dB/decade** 규칙(`logUnits * 20`)을 사용합니다. 에너지·전력 기준(10 dB/decade)이 필요하면 직접 `logUnits * 10`을 계산합니다.
- 실제 함수 파일과 공식 문서 이름은 `LogToDB`가 아니라 `LogToDb`이므로 대소문자를 구분하는 환경에서는 `LogToDb`로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/LogToDb](https://psychtoolbox.org/docs/LogToDb) · 확인: 2026-12-26 · 관련: [DbToLog](DbToLog.md)</sub>
