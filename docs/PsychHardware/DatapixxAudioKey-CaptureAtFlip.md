# DatapixxAudioKey('CaptureAtFlip') — Flip에 맞춰 오디오 캡처 예약

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`DatapixxAudioKey('CaptureAtFlip'[, flipCount=next][, maxDurationSecs=30][, startOffsetSecs=0][, bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);`

앞으로 실행될 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령의 시각 자극 시작 시점에 맞춰 오디오 캡처 시작을 예약해요. 첫 선택 인자 `flipCount`를 빼면 모든 인자가 `DatapixxAudioKey('CaptureNow', ...)`와 같아요.

`flipCount`는 어느 `Screen('Flip')`에서 캡처를 시작할지 정해요. 생략하거나 0 또는 []로 두면 다음 Flip 명령이 캡처를시작해요. 그 외에는 지정한 `flipCount`의 Flip 명령이 캡처를 시작해요. 현재 flipCount는 `PsychDatapixx('FlipCount')`로 조회해요. 예를 들어 flipCount를 현재값+10으로 두면 지금부터 열 번째 Flip 명령 호출에서 캡처가 시작돼요.

캡처가 미래에 일어나므로 이 함수는 캡처 시작 타임스탬프를 반환하지 않아요. 타임스탬프는 미래에야 얻을 수 있어요.

[역주] 원문 예시의 "10'th"는 10th의 표기예요. 또 조회 함수 이름이 `PsychDatapixx`로 적혀 있는데 다른 문서의 `PsychDataPixx`와 대소문자가 달라요. 실제 이름 표기는 미확인이에요.
