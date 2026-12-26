# VideoTextureExtractionDemo — ARToolkit 라이브 비디오 추적 데모

- 원문: https://psychtoolbox.org/docs/VideoTextureExtractionDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

ARToolkit을 써서 라이브 비디오에서 3D 물체를 추적하고 시각화해요.

사용법: `ARToolkitDemo([lightson = 0][, objtype = 3][, multiMarker = 2])`

비디오 데이터를 캡처하고 ARToolkit으로 마커의 강체 위치와 방향을 검출·추적한 뒤, OpenGL로 비디오 위에 대응하는 3D 물체를 시각화하는 최소 데모예요.

파라미터: `multiMarker`를 2(기본값)로 설정하면 단일 마커를 추적해요. 1로 설정하면 단일 마커 가림에 더 견고한 이른바 멀티 마커 또는 복합 마커를 추적해요. 3(=1+2) 설정은 두 유형을 동시에 추적해야 하지만 아직 잘 동작하지 않는 것 같아요. `lightson`, `objtype`의 의미는 원문에 설명이 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoTextureExtractionDemo.m`이에요.

[역주] 페이지 제목은 VideoTextureExtractionDemo인데 사용법 호출 구문은 ARToolkitDemo로 적혀 있어요. 실제 호출명은 미확인이에요. PsychDemos 목록 설명(비디오 캡처와 추적으로 물체 텍스처 추출)과 단독 페이지 본문 설명도 서로 달라요.
