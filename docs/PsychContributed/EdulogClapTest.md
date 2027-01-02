# EdulogClapTest — 박수 소리 주변 데이터로 스트레스 측정 확인

> 📘 원문 번역본: [EdulogClapTest — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogClapTest.md)

- 원문: https://psychtoolbox.org/docs/EdulogClapTest
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

무작위 소음 주변 데이터를 모아 Edulogger가 스트레스를 올바르게 측정하는지 확인하는 박수 테스트(Clap Test)를 수행해요.

`port`는 Edulogger가 연결된 포트이며 Neulog API 창에서 볼 수 있어요. `dur`는 박수 테스트의 지속 시간(초)이며 반응이 보이려면 최소 15초여야 해요. `sps`는 초당 샘플 수이며 최대 5예요. `loggers`는 1차원 셀 배열이고 각 문자열은 Neulog API 문헌의 Edulogger 이름을 지정해요.

`test`는 실험 실행으로 만든 구조체로 `Time`(초, double), `Concern`(샘플 회수에 지정 속도의 두 배보다 오래 걸렸는지, logical), `Event`(선택, 사건 발생 여부, logical) 필드와 Edulogger 종류별 측정 필드를 가져요. `tFig`는 생성된 그래프를 담은 Graphics Object이며 편집해 속성을 바꿀 수 있어요.

호출 구문 전체, 인자 순서, 소음을 내는 시점과 방법은 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychContributed/Eduloggers/EdulogClapTest.m`예요.
