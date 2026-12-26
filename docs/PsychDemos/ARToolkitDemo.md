# ARToolkitDemo — ARToolkit 마커 추적 데모

- 원문: https://psychtoolbox.org/docs/ARToolkitDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`ARToolkitDemo([multiMarker = 2])`

ARToolkit을 써서 실시간 영상에서 3D 물체를 추적하고 시각화하는 PsychDemos 데모예요. 영상 데이터를 캡처하고 ARToolkit을 써서 마커의 강체 위치와 방향을 검출·추적한 뒤, OpenGL로 영상 위에 대응하는 3D 물체를 시각화하는 최소 데모예요.

ARToolkit은 Psychtoolbox를 GNU/Octave 아래에서 실행할 때만 지원되고 Matlab과 함께 쓸 때는 지원되지 않아요. 그래서 이 데모는 Matlab에서는 동작하지 않아요.

파라미터 `multiMarker`를 2(기본값)로 설정하면 단일 마커를 추적해요. 1로 설정하면 이른바 멀티 마커, 즉 단일 마커 가림에 더 강건한 복합 마커를 추적해요. 3(=1+2) 설정은 두 종류 마커를 동시에 추적해야 하지만, 아직 그다지 잘 동작하지 않는 것 같아요.

파일 위치는 `Psychtoolbox/PsychDemos/ARToolkitDemo.m`이에요.
