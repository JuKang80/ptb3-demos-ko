# DatapixxAudioKey('Open') — 오디오 녹음 시스템 열기

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`DatapixxAudioKey('Open' [, sampleRate][, lrMode][, inputJack][, inputGain]);`

녹음용 오디오 시스템을 열어요. 실행 중인 오디오 수집 작업은 중단돼요. 샘플링은 선택 인자 `sampleRate`(8000Hz~96kHz 사이)로 하고, 오디오 입력 채널 수는 `lrMode`로 정해요(0=모노: 왼쪽·오른쪽 채널 평균, 1=왼쪽 채널만, 2=오른쪽 채널만, 3=스테레오).

선택 인자 `inputJack`으로 오디오 입력을 고르고(1=마이크, 2=라인 입력), `inputGain`으로 입력 앰프 게인을 정해요. `inputJack`을 지정하지 않았고 미리 선택된 입력도 없으면 기본값은 마이크 입력이에요.

[역주] 원문은 "96Khz"로 표기해요. 단위 표기는 kHz가 맞아요.
