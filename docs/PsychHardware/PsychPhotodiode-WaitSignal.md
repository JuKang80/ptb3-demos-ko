# PsychPhotodiode('WaitSignal') — 자극 시작 시점 신호 기다리기

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`[onsetTimeSecs, audiodata, rawaudiodata] = PsychPhotodiode('WaitSignal', pdiode [, maxWaitTime=maxDurationSecs][, blocking=1]);`

진행 중인 캡처에서 포토다이오드가 잡은 자극 시작 시점을 기다려요. `PsychPhotodiode('Start')`로 캡처를 시작한 뒤에만 불러야 하고, 그렇지 않으면 오류가 나요.

`maxWaitTime`은 자극 시작 시점을 최대 몇 초까지 기다릴지 정해요. 생략하면 'Start'에 설정한 시간만큼 기다려요. 자극 시작 시점이 아직 오지 않았고 `maxWaitTime`도 지나지 않았다면 `blocking` 플래그가 동작을 정해요. 1이거나 생략하면 자극 시작 시점이나 타임아웃까지 기다리고, 0이면 빈 [] 반환값으로 돌아와서 나중에 'WaitSignal'을 다시 불러 재시도할 수 있어요. 'WaitSignal'에서 돌아오면 데이터 캡처와 신호 대기가 멈추는데, `blocking`을 0으로 두고 폴링했는데 아직 아무것도 잡히지 않은 경우만 예외예요.

`onsetTimeSecs`는 마지막 'Start' 호출 이후 신호 강도가 정해진 수준('TriggerLevel'이나, 더 흔하게는 'CalibrateTriggerLevel'로 설정한 수준)을 처음 넘은 시스템(GetSecs) 시간이에요. 대개 시각 자극이 시작돼 포토다이오드가 빛의 번쩍임을 잡고 사운드카드 입력으로 전압 스파이크를 보낸 시점이에요.

`audiodata`는 실제 타임스탬프 계산에 쓴 전처리된 오디오 데이터 행 벡터예요. `rawaudiodata`는 캡처된 오디오 데이터의 벡터나 행렬로, 모노 녹음이면 1행, 스테레오 녹음 모드면 채널마다 한 행씩 2행 행렬이에요. 각 값은 [-1, 1] 범위의 오디오 신호 샘플이에요.
