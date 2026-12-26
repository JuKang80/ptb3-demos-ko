# DriftingMaskedGratingTutorial — 마스킹된 이동 격자 튜토리얼

- 원문: https://psychtoolbox.org/docs/DriftingMaskedGratingTutorial
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

원문 호출 구문은 `function DriftDemo2(angle, cyclespersecond, f, drawmask)`로 적혀 있어요. 소속 폴더는 PsychDemos 아래 PsychTutorials예요.

[역주] 파일 이름은 DriftingMaskedGratingTutorial인데 원문 호출 구문의 함수명은 DriftDemo2로 적혀 있어, 실제 함수명이 어느 쪽인지는 미확인이에요.

새 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 표시해요. OS X Psychtoolbox에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대신해요. 데모는 약 20초가 지나거나 사용자가 키를 누르면 멈춰요.

격자 텍스처 하나만으로 애니메이션 격자를 온라인으로 그리는 법을 보여 줘요. 정적 사인 격자 텍스처를 만들고, 이어지는 각 프레임에서는 사인 텍스처의 직사각형 부분 영역만 화면에 그려 조리개를 통해 텍스처를 보여 줘요. 부분 영역, 즉 조리개가 프레임마다 이동해 격자가 움직이는 인상을 만들어요. 가우시안 투명도 마스크(투명도 층이 있는 텍스처)로 격자를 마스킹하는 알파 블렌딩 사용법도 보여 줘요. 마지막으로 회전 그리기를 시연하고, 옛 OS-9 `WaitBlanking` 명령을 새 `Flip` 명령으로 흉내 내는 법도 보여 줘요.

인자는 네 개예요. `angle`은 수직 방향에 대한 격자 각도, `cyclespersecond`는 초당 사이클 단위 격자 속도, `f`는 픽셀당 사이클 단위 주파수, `drawmask`는 1로 설정하면 격자 위에 가우시안 조리개를 그려요. 각 인자의 기본값은 원문에 없어 미확인이에요.

CopyWindow와 DrawTexture 비교도 적혀 있어요. OS 9 Psychtoolbox에서는 모든 시간 임계 이미지 표시에, 특히 애니메이션 자극의 동영상 프레임 표시에 `Screen('CopyWindow')`를 썼어요. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소가 아니라 MATLAB 행렬 표시에만 써야 해요. 선·직사각형·타원 같은 다른 그래픽 요소는 애니메이션 전에 오프스크린 창에 미리 그리지 말고 애니메이션 중 표시 창에 직접 그리라고 권해요.

[역주] 원문은 `gaussian`을 소문자로 표기하고, CopyWindow 비교 문단의 `Screen ('CopyWindow")`는 따옴표가 어긋나 있어요. 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/DriftingMaskedGratingTutorial.m`이에요.
