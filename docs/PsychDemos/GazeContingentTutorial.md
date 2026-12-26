# GazeContingentTutorial — 시선 연동 표시 튜토리얼

- 원문: https://psychtoolbox.org/docs/GazeContingentTutorial
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

GazeContingentTutorial은 일반적인 시선 연동(gaze-contingent) 표시를 구현한 데모예요. 소속 폴더는 PsychDemos 아래 PsychTutorials이고, 호출 구문과 인자는 원문에 적혀 있지 않아 미확인이에요.

입력 이미지 하나로 영상 처리를 거쳐 이미지 두 장을 만들어요. 한 장은 참가자가 응시하는 화면 위치(아이트래커 기준)에 보여 주고, 다른 한 장은 시야 주변부에 보여 줘요. 두 이미지는 가우시안 가중치 마스크(조리개)로 서로 블렌딩되며, 마스크는 시선 중심에 놓여 두 이미지 사이를 부드럽게 이어 줘요. 이는 공간 가우시안 가중치 마스크를 기준으로 두 이미지를 합성하는 OpenGL 알파 블렌딩 응용이며, 합성은 그래픽 하드웨어가 맡아요.

[역주] 원문은 `were`(where의 오타로 보임), `peripery`(periphery의 오타), `subjects`(소유격 표기 누락), `gaussian` 소문자로 표기해요. 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/GazeContingentTutorial.m`이에요.
