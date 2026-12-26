# TextureChannelsTest — 행렬 층과 RGBA 텍스처 채널 대응 테스트

- 원문: https://psychtoolbox.org/docs/TextureChannelsTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. 행렬 층이 RGBA 텍스처 채널에 제대로 할당되는지 테스트해요.

테스트 중에는 검은 배경에 빨간 사각형, 키 입력 뒤 검은 배경에 초록 사각형, 키 입력 뒤 검은 배경에 파란 사각형, 키 입력 뒤 검은 화면 순서로 보여야 해요. 각 단계마다 키를 눌러 다음으로 넘어가요.

다른 색이 다른 순서로 보이면 Screen('MakeTexture')의 RGBA 경로 어딘가가 깨진 것이에요. 예를 들어 기계의 엔디언(endian) 문제 때문일 수 있어요.

원본 파일은 `Psychtoolbox/PsychTests/TextureChannelsTest.m`이에요.
