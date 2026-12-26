# PutImageTest — NormalizedHighresColorRange와 PutImage 테스트

- 원문: https://psychtoolbox.org/docs/PutImageTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. 'NormalizedHighresColorRange'와 함께 쓸 때 Screen('PutImage')가 제대로 동작하는지 테스트해요.

Denis Pelli의 PutImageBug.m에서 파생됐어요. 2017년 6월 이전 PTB 릴리스에서는 기대대로 동작하지 않았고, 지금은 버그 수정이 올바른지 확인하는 테스트예요.

원본 파일은 `Psychtoolbox/PsychTests/PutImageTest.m`이에요.
