# EdulogRun — Edulogger 실행과 데이터 반환

> 📘 원문 번역본: [EdulogRun — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogRun.md)

지정한 Edulogger 센서들을 정해진 지속 시간과 샘플링 속도로 실행하고 측정 데이터를 구조체로 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
loggers = {'GSR', 'Pulse'};
output = EdulogRun(port, 30, 5, loggers);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | Edulogger가 연결된 포트 번호(Neulog API 창에서 확인) | 필수 |
| `dur` | 측정 지속 시간(초, 충분한 반응 관찰을 위해 최소 `15`초 이상 권장) | 필수 |
| `sps` | 초당 샘플 수(최대 `5`) | 필수 |
| `loggers` | Neulog API 기준 Edulogger 이름 문자열의 1차원 셀 배열 | 필수 |

## 주의할 점

- 반환 구조체 `output`에는 `Time`(초, `double`), `Concern`(샘플 회수 지연 여부, `logical`) 및 `loggers`에 지정한 각 센서 이름과 동일한 이름의 측정 필드가 포함됩니다.
- 샘플링 속도 `sps`는 최대 5 Hz로 제한됩니다.

---
<sub>출처: [psychtoolbox.org/docs/EdulogRun](https://psychtoolbox.org/docs/EdulogRun) · 확인: 2026-12-26 · 관련: [Eduloggers](Eduloggers.md), [EdulogPlot](EdulogPlot.md), [EdulogTest](EdulogTest.md), [EdulogClapTest](EdulogClapTest.md)</sub>
