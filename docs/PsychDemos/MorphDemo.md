# MorphDemo — moglmorpher로 3D 모양을 빠르게 모핑·렌더링하는 데모

- 원문: https://psychtoolbox.org/docs/MorphDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `function MorphDemo([textureon][, dotson][, normalson][, stereomode])`

빠른 3D 모양 모핑과 렌더링을 위한 "moglmorpher" 사용을 보여 줘요. moglmorpher의 목적과 기능은 "help moglmorpher"를 보라고 해요. 이 데모는 OBJ 파일에서 모핑 가능한 모양 두 개를 불러와, 단순 사인 함수로 모핑의 시간 경과를 정해 서로에게로 계속 모핑해요.

데모는 몇 가지 제한과 함께 OpenGL-ES1과 호환돼요. CPU 기반의 느린 모핑만 되고, `dotson` 플래그는 무시돼요.

조작 키는 이래요. 'a'는 물체를 관찰자에게서 멀리 옮겨 축소하고, 'z'는 물체를 관찰자에게 가까이 옮겨 확대해요. 'k'와 'l'은 축을 중심으로 물체를 회전시키고, 'ESC'는 데모를 종료해요.

옵션은 이래요. `textureon`을 1로 설정하면 물체에 텍스처가 입혀지고, 그렇지 않으면 텍스처 없이 음영만 들어가요. 기본값은 0이에요. `dotson`이 0이면(기본값) 표면만 보여 주고, 1이면 밑에 있는 메시의 버텍스를 시각화하는 점 몇 개를 그려요. 2이면 메시 자체를 모양 위에 겹쳐 보여 주고, 3이나 4이면 투영된 버텍스 2D 좌표도 표준 Matlab 그림 창에 시각화해요. `normalson`을 1로 설정하면 표면 법선 벡터를 표면 위 작은 녹색 선으로 시각화해요. `stereomode = n`에서 n>0이면 스테레오스코픽 렌더링을 켜요. 모양을 약간 다른 두 시점에서 렌더링하고 Psychtoolbox 내장 스테레오 표시 알고리즘 중 하나로 3D 자극을 제시해요. 매우 예비적이라 아직 그다지 잘 동작하지 않는다고 해요.

이 데모와 모핑 가능한 OBJ 모양은 독일 Tuebingen의 MPI for Biological Cybernetics 소속 Dr. Quoc C. Vuong이 기여했어요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphDemo.m`이에요.

[역주] 원문의 "morpheable", "continously", "cpu" 표기는 원문 표기로 보여요. `normalson`·`stereomode`의 기본값은 원문에 없어 미확인이에요.
