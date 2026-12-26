# AlphaImageDemo — 가우시안 마스크 이미지 표시하기

- 원문: https://psychtoolbox.org/docs/AlphaImageDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

AlphaImageDemo는 `Screen('DrawTexture')` 명령으로 커서 위치에 고정된 가우시안 마스킹 이미지를 표시하는 데모예요. 소속 폴더는 PsychDemos예요. 호출 구문과 인자는 원문에 적혀 있지 않아 미확인이에요.

이 데모는 가우시안 투명도 마스크로 마스킹한 이미지를 표시해서 OpenGL 알파 블렌딩의 응용을 보여 줘요. 각 프레임에서는 먼저 이미지를 그려요. 그다음 투명도 마스크로 작동하는 텍스처를 이미지 위에 그려서 이미지의 선택된 부분만 남겨요. 원문은 텍스처를 두 개만 쓴다고 짚어요. 하나는 이미지를 담고, 다른 하나는 마스크를 정의해요.

[역주] 원문은 `gaussian`을 소문자로 표기하고, 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/AlphaImageDemo/AlphaImageDemo.m`이에요.
