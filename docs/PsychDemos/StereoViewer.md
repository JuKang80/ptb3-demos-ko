# StereoViewer — 스테레오 이미지 쌍 뷰어

- 원문: https://psychtoolbox.org/docs/StereoViewer
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `StereoViewer(leftimfile, rightimfile [,stereoMode=8] [,imaging=0])`

스테레오 이미지 쌍을 위한 최소 구성 뷰어예요. 왼눈 이미지는 `leftimfile` 파일에서, 오른눈 이미지는 `rightimfile` 파일에서 읽어요.

`stereoMode`는 제시 모드로 기본값은 모드 8(적청 아나글리프)이에요. `imaging`을 1로 설정하면 스테레오 표시에 Psychtoolbox 이미징 파이프라인을 써서 아나글리프 스테레오 게인을 설정할 수 있어요.

뷰어는 이미지 쌍을 그냥 보여 줘요. 왼쪽 이미지는 화면 중앙에 있고, 오른쪽 이미지 위치는 마우스 커서를 움직여 눈 사이 거리에 맞게 옮길 수 있어요. 아무 키나 누르면 뷰어가 종료돼요.

파일 위치는 `Psychtoolbox/PsychDemos/StereoViewer.m`이에요.

[역주] 원문의 "right images position" 표기는 원문 표기로 보여요.
