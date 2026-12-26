# DriftDemo3 — 최소 코드로 애니메이션 격자 그리기

- 원문: https://psychtoolbox.org/docs/DriftDemo3
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftDemo3는 새로운 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `function DriftDemo3([cyclespersecond=1][, p=32])`예요.

OpenGL-Psychtoolbox에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대신해요. 데모는 60초가 지나거나 사용자가 키를 누르면 멈춰요. 이 데모는 최소한의 코드와 복잡도로 격자 텍스처 하나만 써서 애니메이션 격자를 온라인으로 그리는 방법을 보여 줘요. 제한이 있어서, 픽셀 단위 격자의 공간 주기가 패턴 전체 크기를 나머지가 없이 나눠야 하고 격자 크기가 256이나 512나 1처럼 2의 거듭제곱이어야 해요. 임의의 격자 크기와 마스킹된 격자도 되는 더 복잡하지만 일반적인 해법은 DriftDemo2를, 최근 그래픽 하드웨어에서만 되는 아주 빠르고 효율적인 방법은 DriftDemo4를 보라고 원문이 안내해요.

정적인 사인 격자가 있는 텍스처 하나를 만들어요. 이 텍스처는 너비와 높이가 2의 거듭제곱인 텍스처예요. 이런 텍스처는 각 방향으로 무한히 뻗어 텍스처 이미지 패턴이 각 방향으로 주기적으로 반복되는 것처럼 특수 스크롤링 모드로 그릴 수 있어요. 이어지는 각 프레임에서는 텍스처 크기와 같은 직사각형 영역을 화면에 그려요. `Screen('DrawTexture')` 명령의 `srcRect`인 이 영역이 프레임마다 이동해요. 그래픽 하드웨어가 이 특수 텍스처를 각 방향으로 무한히 반복되는 것처럼 보이게 하므로 움직이는 격자라는 인상을 만들어요.

파라미터는 다음과 같아요. `cyclespersecond`는 초당 사이클 단위의 격자 속도예요. `p`는 픽셀 단위의 격자 공간 주기예요.

CopyWindow와 DrawTexture의 차이는 DriftDemo와 같아요. OS 9 Psychtoolbox에서는 시간에 민감한 이미지 표시에 모두 `Screen('CopyWindow')`를 썼고, `Screen('DrawTexture')`는 MATLAB 행렬 표시에만 써야 하며, 선·직사각형·타원 같은 요소는 애니메이션 중에 표시 창에 직접 그리는 것을 원문이 권해요.

[역주] 원문은 `Screen ('CopyWindow")`로 따옴표가 어긋나 있고, 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo3.m`이에요.
