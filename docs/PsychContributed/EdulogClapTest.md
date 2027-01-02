# EdulogClapTest — 박수 소리 주변 데이터로 스트레스 측정 확인

> 📘 원문 번역본: [EdulogClapTest — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogClapTest.md)

갑작스러운 박수 소음 전후의 생체 신호 데이터를 수집하고 그래프로 그려 Edulogger 센서가 스트레스 반응을 정상 측정하는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
loggers = {'GSR', 'Pulse'};
[testData, testFig] = EdulogClapTest(port, 20, 5, loggers);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | Edulogger가 연결된 포트 번호(Neulog API 창에서 확인) | 필수 |
| `dur` | 박수 테스트 지속 시간(초, 반응 확인을 위해 최소 `15`초 이상 권장) | 필수 |
| `sps` | 초당 샘플 수(최대 `5`) | 필수 |
| `loggers` | Neulog API 기준 Edulogger 이름 문자열의 1차원 셀 배열 | 필수 |

## 주의할 점

- 반환 구조체 `test`에는 `Time`(초, `double`), `Concern`(샘플 회수 지연 여부, `logical`), 선택 필드 `Event`(사건 발생 여부, `logical`)와 각 Edulogger 이름별 측정 필드가 담깁니다.
- 함께 반환되는 `tFig`는 그래프를 담은 MATLAB Graphics Object로, 생성 후 축이나 제목 등의 속성을 직접 수정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/EdulogClapTest](https://psychtoolbox.org/docs/EdulogClapTest) · 확인: 2026-12-26 · 관련: [Eduloggers](Eduloggers.md), [EdulogTest](EdulogTest.md), [EdulogRun](EdulogRun.md), [EdulogPlot](EdulogPlot.md)</sub>
