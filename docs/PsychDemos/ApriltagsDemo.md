# ApriltagsDemo — April 태그 마커 추적 데모

- 원문: https://psychtoolbox.org/docs/ApriltagsDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`ApriltagsDemo([camId][, colordepth=1][, tagSize=0.017][, tagFamily='tag16h5'][, targetMarkers])`

April 태그 마커를 추적하고 실시간 영상에 시각화하는 PsychDemos 데모예요. 영상 데이터를 캡처하고 PsychCV 내장 apriltag 마커 추적을 써서 그런 기준 마커의 강체 위치와 방향을 검출·추적한 뒤, OpenGL로 마커 실시간 영상 위에 대응하는 3D 물체를 시각화하는 최소 데모예요.

이 데모는 출발점으로만 쓸 수 있어요. 특정 사용 사례에 맞게 설정해야 할 파라미터가 너무 많아서 전부 함수 파라미터로 넘길 수는 없어요. 코드를 읽고, 생각하고, 그에 맞게 고치세요.

선택 파라미터는 이래요. `camId`는 쓸 카메라의 Id이고 `[]`는 기본 카메라를 골라요. `colordepth`는 영상 캡처 모드로 1 = 모노/회색, 3 = RGB 컬러, 4 = RGBA 컬러예요. `tagSize`는 미터 단위 April 태그 크기(모서리 길이)로 3D 자세 추정에 필요해요. `tagFamily`는 쓸 April 태그 계열이에요. `targetMarkers`는 추적해서 반환할 마커 id 목록이고, 기본값 `[]`는 "모든 마커"예요.

아무 키나 누르면 데모가 끝나요.

파일 위치는 `Psychtoolbox/PsychDemos/ApriltagsDemo.m`이에요.
