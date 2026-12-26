# DriftDemo — 텍스처로 애니메이션 격자 그리기

- 원문: https://psychtoolbox.org/docs/DriftDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftDemo는 새로운 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 호출 구문과 인자는 원문에 적혀 있지 않아 미확인이에요.

Psychtoolbox-3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대신해요. 이 데모는 프레임 애니메이션을 하는 아주 단순하고 기본적인 데모예요. 격자와 가보를 그리는 훨씬 효율적인 방법은 DriftDemo2, DriftDemo3, DriftDemo4, ProceduralGaborDemo, GarboriumDemo, ProceduralGarboriumDemo, DriftWaitDemo를 보라고 원문이 안내해요.

CopyWindow와 DrawTexture의 차이는 다음과 같아요. OS 9 Psychtoolbox에서는 애니메이션 자극의 동영상 프레임 표시를 비롯해 시간에 민감한 이미지 표시에 모두 `Screen('CopyWindow')`를 썼어요. 반대로 `Screen('DrawTexture')`는 모든 그래픽 요소 표시에 쓰면 안 되고 MATLAB 행렬 표시에만 써야 해요. 선, 직사각형, 타원 같은 다른 그래픽 요소는 애니메이션 전에 오프스크린 창에 렌더링하기보다 애니메이션 중에 표시 창에 직접 그리는 것을 원문이 권해요.

[역주] 원문은 `Screen ('CopyWindow")`로 여는 작은따옴표와 닫는 큰따옴표가 어긋나 있고, `bare bones`로 표기하며, 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo.m`이에요.
