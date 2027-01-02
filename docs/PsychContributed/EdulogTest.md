# EdulogTest — Edulogger 작동 테스트

> 📘 원문 번역본: [EdulogTest — 원문 충실 번역](../../docs-full-ko/PsychContributed/EdulogTest.md)

- 원문: https://psychtoolbox.org/docs/EdulogTest
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

Edulogger가 작동하는지 확인하는 테스트를 수행한 뒤 데이터를 그래프로 그려요. 이 프로그램은 사용자가 데이터가 받아들일 만하다고 확인하거나 취소할 때까지 반복돼요.

[역주] 원문은 acceptible이라고 적었어요. acceptable의 오타로 보여요.

`port`는 Edulogger가 연결된 포트이며 Neulog API 창에서 볼 수 있어요. `dur`는 박수 테스트의 지속 시간(초)이며 반응이 보이려면 최소 15초여야 해요. `sps`는 초당 샘플 수이며 최대 5예요. `loggers`는 1차원 셀 배열이고 각 문자열은 Neulog API 문헌의 Edulogger 이름을 지정해요.

`test`는 실험 실행으로 만든 구조체로 `Time`(초, double), `Concern`(샘플 회수에 지정 속도의 두 배보다 오래 걸렸는지, logical), `Event`(선택, 사건 발생 여부, logical) 필드와 Edulogger 종류별 측정 필드를 가져요. `tFig`는 생성된 그래프를 담은 Graphics Object이며 편집해 속성을 바꿀 수 있어요.

호출 구문 전체와 인자 순서는 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychContributed/Eduloggers/EdulogTest.m`예요.
