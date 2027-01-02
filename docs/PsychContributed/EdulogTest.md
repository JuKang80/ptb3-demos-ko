# EdulogTest — Edulogger 작동 테스트

> 📘 원문 번역본: [EdulogTest — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogTest.md)

Edulogger 센서가 정상 동작하는지 측정하고 결과를 그래프로 표시하며, 사용자가 데이터를 승인하거나 취소할 때까지 테스트를 반복하는 함수입니다.

## 자주 쓰는 예시

```matlab
loggers = {'GSR', 'Pulse'};
[testData, testFig] = EdulogTest(port, 15, 5, loggers);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | Edulogger가 연결된 포트 번호(Neulog API 창에서 확인) | 필수 |
| `dur` | 테스트 지속 시간(초, 최소 `15`초 이상 권장) | 필수 |
| `sps` | 초당 샘플 수(최대 `5`) | 필수 |
| `loggers` | Neulog API 기준 Edulogger 이름 문자열의 1차원 셀 배열 | 필수 |

## 주의할 점

- 사용자가 측정 품질을 확인해 수락하거나 취소할 때까지 루프 형태로 재측정과 그래프 출력을 반복합니다.
- 반환값 `test` 구조체에는 `Time`, `Concern`, 선택 필드 `Event`와 각 로거별 측정값이 담기며, `tFig`로 생성된 그래프 속성을 편집할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/EdulogTest](https://psychtoolbox.org/docs/EdulogTest) · 확인: 2026-12-26 · 관련: [Eduloggers](Eduloggers.md), [EdulogClapTest](EdulogClapTest.md), [EdulogRun](EdulogRun.md), [EdulogPlot](EdulogPlot.md)</sub>
