# EdulogRun — Edulogger 실행과 데이터 반환

> 📘 원문 번역본: [EdulogRun — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogRun.md)

- 원문: https://psychtoolbox.org/docs/EdulogRun
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

지정한 Edulogger들을 지정한 시간 동안 지정한 시간 해상도로 실행해요.

`port`는 Edulogger가 연결된 포트이며 Neulog API 창에서 볼 수 있어요. `dur`는 박수 테스트(clap test)의 지속 시간(초)이며, 반응이 보이려면 최소 15초여야 해요.

[역주] 이 함수는 일반 실행 함수인데도 원문이 `dur`를 박수 테스트 지속 시간으로 설명해요. EdulogClapTest 설명을 복사한 것으로 보이며, 일반 실행에서도 15초가 필요한지는 미확인이에요.

`sps`는 Edulogger가 초당 취하는 샘플 수이며 최대 5예요. `loggers`는 1차원 셀 배열이고, 각 문자열은 Neulog API 문헌에 적힌 서로 다른 Edulogger 이름을 지정해요.

`output`은 Edulogger 실험을 실행해 만든 구조체예요. `Time`은 각 샘플의 실험 시작 이후 시간(초, double)이고, `Concern`은 각 샘플을 가져오는 데 지정한 샘플 속도의 두 배보다 오래 걸렸는지 여부(logical)예요. 사용한 Edulogger 종류마다 필드가 하나씩 더 있으며 `data.Time`의 각 시점 측정값을 담아요. 필드 이름은 `loggers`에 지정한 이름과 맞아야 해요.

호출 구문 전체와 인자 순서는 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychContributed/Eduloggers/EdulogRun.m`예요.
