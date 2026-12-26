# TextBugTest — 텍스처 사용 후 DrawText가 안 되는 버그 테스트

- 원문: https://psychtoolbox.org/docs/TextBugTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. 텍스처를 먼저 쓴 뒤 텍스트를 그리면 'DrawText'가 동작하지 않는 텍스트 버그를 테스트해요. 많은 사람이 보고한 버그예요.

텍스트를 텍스처보다 먼저 그리는 경우와 텍스처를 텍스트보다 먼저 그리는 경우를 모두 테스트해요. 지금은 Screen이 이 테스트를 통과해야 해요.

원본 파일은 `Psychtoolbox/PsychTests/TextBugTest.m`이에요.
