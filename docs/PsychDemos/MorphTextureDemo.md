# MorphTextureDemo — moglmorpher로 3D 모양과 텍스처를 모핑하는 데모

- 원문: https://psychtoolbox.org/docs/MorphTextureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `function MorphTextureDemo([dotson][, normalson][,stereomode][, usefastoffscreenwindows])`

빠른 3D 모양과 텍스처의 모핑과 렌더링을 위한 "moglmorpher" 사용을 보여 줘요. moglmorpher의 목적과 기능은 "help moglmorpher"를 보라고 해요. 이 데모는 OBJ 파일에서 모핑 가능한 모양 두 개와 텍스처 두 개를 불러와, 단순 사인 함수로 모핑의 시간 경과를 정해 서로에게로 계속 모핑해요.

조작 키는 이래요. 'a'는 물체를 관찰자에게서 멀리 옮겨 축소하고, 'z'는 물체를 관찰자에게 가까이 옮겨 확대해요. 'k'와 'l'은 축을 중심으로 물체를 회전시키고, 'ESC'는 데모를 종료해요.

옵션은 이래요. `dotson`이 0이면(기본값) 표면만 보여 주고, 1이면 밑에 있는 메시의 버텍스를 시각화하는 점 몇 개를 그려요. 2이면 메시 자체를 모양 위에 겹쳐 보여 주고, 3이나 4이면 투영된 버텍스 2D 좌표도 표준 Matlab 그림 창에 시각화해요. `normalson`을 1로 설정하면 표면 법선 벡터를 표면 위 작은 녹색 선으로 시각화해요. `stereomode = n`에서 n>0이면 스테레오스코픽 렌더링을 켜요. 모양을 약간 다른 두 시점에서 렌더링하고 Psychtoolbox 내장 스테레오 표시 알고리즘 중 하나로 3D 자극을 제시해요. 매우 예비적이라 아직 그다지 잘 동작하지 않는다고 해요. `usefastoffscreenwindows`를 0으로 설정하면(기본값) 어떤 그래픽 카드에서도 동작해요. 최신 하드웨어가 있으면 1로 설정하라고 해요. 그러면 빠른 오프스크린 창 지원이 켜지고 모양 모핑 구현이 훨씬 빨라져요.

이 데모와 모핑 가능한 OBJ 모양은 독일 Tuebingen의 MPI for Biological Cybernetics 소속 Dr. Quoc C. Vuong이 기여했어요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphTextureDemo.m`이에요.

[역주] 원문의 "morpheable", "continously", 호출 구문의 `[,stereomode]` 공백 표기는 원문 표기로 보여요. `normalson`·`stereomode`의 기본값은 원문에 없어 미확인이에요.
