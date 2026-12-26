# PsychPhotodiode('Open') — 녹음용 오디오 장치 열기

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`pdiode = PsychPhotodiode('Open' [deviceIndex][, sampleRate][, lrMode]);`

녹음용으로 오디오 장치 'deviceIndex'를 열어요. 오디오 샘플링은 선택 인자인 'sampleRate'와 지정한 오디오 입력 채널 수로 수행돼요. 'lrMode'는 0 = 모노(왼쪽과 오른쪽 채널의 합), 1 = 왼쪽 채널만, 2 = 오른쪽 채널만, 3 = 채널 평균이에요.

[역주] 원문 호출 구문은 'Open' 뒤 deviceIndex 앞에 쉼표가 없어요. 다른 선택 인자 표기와 달라 쉼표 누락으로 보여요.
