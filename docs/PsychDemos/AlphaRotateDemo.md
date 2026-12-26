# AlphaRotateDemo — 회전 격자 마스킹하기

- 원문: https://psychtoolbox.org/docs/AlphaRotateDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `AlphaRotateDemo(numFrames, ifis)`예요. 소속 폴더는 PsychDemos예요.

`numFrames`는 이동 격자에 쓸 격자 텍스처 수이고, `ifis`는 개별 텍스처를 그리는 사이에 기다릴 모니터 주사 횟수예요. 두 인자의 기본값은 원문에 없어 미확인이에요.

OS X에서 새 `Screen('DrawTexture')` 명령으로 회전 격자를 표시해요. OS X Psychtoolbox에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대신해요. 가우시안 투명도 마스크로 회전 격자를 마스킹하는 알파 블렌딩 응용을 보여 줘요. 각 프레임에서는 먼저 격자를 그리고, 그다음 투명도 마스크로 작동하는 텍스처를 격자 위에 그려 격자의 선택된 부분을 가려요.

[역주] 원문은 `Alpha blending`에서 Alpha만 대문자로, `gaussian`을 소문자로 표기해요. 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/AlphaRotateDemo.m`이에요.
