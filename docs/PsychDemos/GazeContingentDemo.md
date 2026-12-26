# GazeContingentDemo — 시선 연동 디스플레이 데모

- 원문: https://psychtoolbox.org/docs/GazeContingentDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (호출 구문이 원문에 없어 미확인)

범용 시선 연동(gaze-contingent) 디스플레이의 데모 구현이에요. 호출 구문은 원문에 없어 미확인이에요.

입력 이미지 하나를 받아 이미지 처리를 거쳐 이미지 두 개를 만들어요. 하나는 피험자가 응시하는(아이트래커 기준) 화면 위치에 보여 줄 이미지이고, 다른 하나는 피험자 시야의 주변부에 보여 줄 이미지예요. 두 이미지는 가우시안 가중 마스크(조리개)를 통해 서로 섞여요. 마스크는 시선 중심에 놓여 두 이미지 사이에 부드러운 전환을 만들어요.

이는 공간 가우시안 가중 마스크를 바탕으로 이미지 두 개를 합성하는 OpenGL 알파 블렌딩의 응용을 보여 줘요. 합성은 그래픽 하드웨어가 해요.

선택 파라미터 `usehmd`를 1로 설정하면 데모가 VR HMD에 표시하고, 그 HMD에 지원되는 아이트래커가 있으면 사용자의 추적된 시선에 맞춰 중심와 영역을 시선 연동으로 움직이는 데 써요.

같이 보기: PsychDemos, MovieDemo, DriftDemo

파일 위치는 `Psychtoolbox/PsychDemos/GazeContingentDemo.m`이에요.

[역주] 원문의 "were"(where), "peripery"(periphery), "suported"(supported), "users"(user's), 소문자 "gaussian"은 오타·표기로 보여요.
