# DriftDemo2 — 텍스처 하나로 애니메이션 격자 그리기

- 원문: https://psychtoolbox.org/docs/DriftDemo2
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftDemo2는 새로운 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `function DriftDemo2([angle=30][, cyclespersecond=1][, f=0.05][, drawmask=1][, gratingsize=400])`예요.

Psychtoolbox 3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대신해요. 데모는 약 20초가 지나거나 사용자가 키를 누르면 멈춰요. 이 데모는 1차원 격자 텍스처 하나만으로 애니메이션 2차원 격자를 온라인으로 그리는 방법을 보여 줘요. 정적인 코사인 격자 텍스처 하나를 만들고, 이어지는 각 프레임에서는 텍스처의 직사각형 부분 영역만 화면에 그려서 기본적으로 조리개를 통해 텍스처를 보여 줘요. 부분 영역, 곧 조리개가 프레임마다 이동해서 움직이는 격자라는 인상을 만들어요.

이 데모는 가우시안 투명도 마스크(투명도 레이어가 있는 텍스처)로 격자를 마스킹하는 알파 블렌딩 사용법도 보여 줘요. 마지막으로 회전 그리기와, 새로운 Flip 명령으로 옛 OS-9 `WaitBlanking` 명령을 흉내 내는 방법도 시연해요.

선택 파라미터는 다음과 같아요. `angle`은 수직 방향에 대한 격자의 각도예요. `cyclespersecond`는 초당 사이클 단위의 격자 속도예요. `f`는 픽셀당 사이클 단위의 격자 주파수예요. `drawmask`를 1로 설정하면 격자 위에 가우시안 조리개가 그려져요. `gratingsize`는 화면 픽셀 단위의 보이는 격자 크기예요.

CopyWindow와 DrawTexture의 차이는 DriftDemo와 같아요. OS 9 Psychtoolbox에서는 시간에 민감한 이미지 표시에 모두 `Screen('CopyWindow')`를 썼고, `Screen('DrawTexture')`는 MATLAB 행렬 표시에만 써야 하며, 선·직사각형·타원 같은 요소는 애니메이션 중에 표시 창에 직접 그리는 것을 원문이 권해요.

[역주] 원문은 `Screen ('CopyWindow")`로 따옴표가 어긋나 있고, `alpha-blending`, `gaussian`, `OS-9`로 표기하며, 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo2.m`이에요.
