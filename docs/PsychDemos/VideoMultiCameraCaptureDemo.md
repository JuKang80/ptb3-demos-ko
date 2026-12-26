# VideoMultiCameraCaptureDemo — 여러 카메라 동시 캡처 데모

- 원문: https://psychtoolbox.org/docs/VideoMultiCameraCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

내장 비디오 캡처 엔진의 간단한 사용법을 보여 줘요.

`VideoMultiCameraCaptureDemo([deviceIds=all][, syncmode=0][, movieName])`

컴퓨터에 연결된 모든 카메라에서 동시에 캡처하거나, 선택 벡터 `deviceIds`에 지정하면 카메라 부분집합에서 캡처한 뒤, 비디오 피드를 각각의 Psychtoolbox 창에 보여 줘요.

선택 `syncmode` 플래그로 다중 카메라 캡처의 동기화 전략을 고를 수 있어요. 0 = 없음, 모두 자유 실행. 4 = 소프트웨어 동기화, 8 = Firewire 버스 동기화, 16 = 하드웨어(TTL) 트리거 동기화예요.

선택 `movieName` 문자열을 주면 각 카메라의 비디오를 전용 무비 파일에 기록하는 기능이 켜져요. 파일은 movieName과 고유한 카메라 번호로 이뤄져요.

기본값으로는 해상도 640 x 480 픽셀에서 초당 30프레임의 캡처 속도를 요청하고, 캡처한 각 이미지의 타임코드와 프레임 간 간격을 각 창의 왼쪽 위에 표시해요.

ESCape 키를 누르면 데모가 끝나요. 10분 시간 제한에 도달해도 자동으로 끝나요.

이 데모에는 하드코딩된 파라미터가 여럿 있어, 카메라에서의 Bayer 필터링과 호스트 cpu에서의 필터링, 기록된 비디오 재생 중 오프라인 필터링 같은 것을 가지고 놀며 품질, cpu 부하, 속도, 버스 대역폭 사용 사이의 서로 다른 트레이드오프를 고를 수 있어요. 높은 비트 깊이(> 8 bpc) 색상·휘도 형식, 무손실 비디오 기록 등도 가지고 놀 수 있어요. 원하는 대로 변수를 바꾸고 소스를 주의 깊게 읽으세요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoMultiCameraCaptureDemo.m`이에요.

[역주] 원문의 "cameras video", 소문자 "cpu"는 표기로 보여요.
