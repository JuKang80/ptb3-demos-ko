# TextToStuffColorMismatchTest — 텍스트가 요청한 색으로 그려지는지 테스트

- 원문: https://psychtoolbox.org/docs/TextToStuffColorMismatchTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. 텍스트가 그리라고 요청한 색 그대로 그려지는지 테스트해요.

과거에는 아주 오래전 PTB 릴리스에서 쓰던 OSX CoreText 렌더러의 버그를 보여 주는 용도였어요. 지금은 기본으로 OS 독립 플러그인 텍스트 렌더러를 쓰므로, 이 테스트는 그 렌더러를 대상으로 해요.

이력은 이래요. 2015년 6월 16일에 mk가 사용자 shandelman116이 제공한 코드에서 파생했고, 2015년 7월 14일에 OSX에서 렌더러 0이 CoreText인 상황에 맞게 고쳤으며, 2021년 11월 14일에 불필요한 코드를 많이 걷어 냈어요.

원본 파일은 `Psychtoolbox/PsychTests/TextToStuffColorMismatchTest.m`이에요.
