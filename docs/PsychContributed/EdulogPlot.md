# EdulogPlot — Edulog 데이터 그래프 그리기

> 📘 원문 번역본: [EdulogPlot — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogPlot.md)

- 원문: https://psychtoolbox.org/docs/EdulogPlot
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

Edulog 데이터로 그래프를 만들어요.

`data`는 Edulogger 실험을 실행해 만든 구조체예요. `Time`은 각 샘플의 실험 시작 이후 시간(초, double), `Concern`은 각 샘플을 가져오는 데 지정한 샘플 속도의 두 배보다 오래 걸렸는지 여부(logical), `Event`(선택)는 이 시점에 사건이 일어났는지 여부(logical)예요. 사용한 Edulogger 종류마다 필드가 하나씩 더 있으며 `data.Time`의 각 시점 측정값을 담고, 필드 이름은 `loggers`에 지정한 이름과 맞아야 해요.

`loggers`는 1차원 셀 배열이고, 각 문자열은 Neulog API 문헌에 적힌 서로 다른 Edulogger 이름을 지정해요.

`fig`는 생성된 그래프를 담은 Graphics Object이며, 이 객체를 편집해 그래프 속성을 바꿀 수 있어요.

호출 구문 전체와 인자 순서는 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychContributed/Eduloggers/EdulogPlot.m`예요.
