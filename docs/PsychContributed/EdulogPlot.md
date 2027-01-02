# EdulogPlot — Edulog 데이터 그래프 그리기

> 📘 원문 번역본: [EdulogPlot — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogPlot.md)

Edulogger 실험에서 수집한 데이터 구조체를 시각화하여 그래프를 생성하고 Graphics Object 핸들을 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
loggers = {'GSR', 'Pulse'};
fig = EdulogPlot(data, loggers);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `data` | `Time`, `Concern`, 선택 `Event` 및 각 로거별 측정 필드를 담은 Edulogger 결과 구조체 | 필수 |
| `loggers` | 그래프에 표시할 Edulogger 이름 문자열의 1차원 셀 배열(`data` 필드명과 일치해야 함) | 필수 |

## 주의할 점

- `data.Time`은 실험 시작 이후 경과 시간(초, `double`), `data.Concern`은 샘플 회수가 지정 주기의 두 배를 초과했는지 나타내는 논리값(`logical`)입니다.
- 반환값 `fig`를 통해 그래프 스타일, 축 범위, 레이블 등의 속성을 자유롭게 편집할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/EdulogPlot](https://psychtoolbox.org/docs/EdulogPlot) · 확인: 2026-12-26 · 관련: [Eduloggers](Eduloggers.md), [EdulogRun](EdulogRun.md), [EdulogTest](EdulogTest.md), [EdulogClapTest](EdulogClapTest.md)</sub>
