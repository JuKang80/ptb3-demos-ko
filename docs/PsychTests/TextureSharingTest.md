# TextureSharingTest — OpenGL 컨텍스트 자원 공유 테스트

- 원문: https://psychtoolbox.org/docs/TextureSharingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문은 원문에 없어 미확인)

OpenGL 컨텍스트 자원 공유를 테스트해요.

온스크린 창 하나용으로 텍스처를 만들고, 두 번째 창을 열어요. 두 창 모두에 텍스처를 그려요. 동작해야 하고, 안 되면 GPU 드라이버 버그예요.

원본 파일은 `Psychtoolbox/PsychTests/TextureSharingTest.m`이에요.
