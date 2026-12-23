# PsychPhotodiode — 포토다이오드로 시각 자극 시작 시점 측정

- 원문: https://psychtoolbox.org/docs/PsychPhotodiode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

포토다이오드와 PsychPortAudio로 시각 자극 시작 시점을 측정해요. 사운드카드 오디오 입력에 연결한 포토다이오드 신호를 PsychPortAudio로 녹음하고, 포토다이오드가 잡은 빛의 번쩍임에서 자극 시작 시점 타임스탬프를 계산해요. 말하자면 사운드카드를 자동 타임스탬프가 달린 작은 오실로그래프처럼 쓰는 거예요.

[역주] 원문의 "Iow."는 i.e. 또는 in other words의 오타로 보이고, "oszillograph"는 oscillograph의 독일식 철자예요.

## 하위 함수

- `pdiode = PsychPhotodiode('Open' [, deviceIndex][, sampleRate][, lrMode])` — 녹음용 오디오 장치를 열어요. `lrMode`는 0 = 모노(좌우 채널 합), 1 = 왼쪽만, 2 = 오른쪽만, 3 = 채널 평균이에요.
- `PsychPhotodiode('Close', pdiode)` — 오디오 장치를 닫아요.
- `startTime = PsychPhotodiode('Start', pdiode [, maxDurationSecs=3])` — 캡처를 즉시 시작하고 실제 시작(예정) 타임스탬프를 돌려줘요. `maxDurationSecs`가 캡처 상한이며 기본값은 3초예요.
- `[onsetTimeSecs, audiodata, rawaudiodata] = PsychPhotodiode('WaitSignal', pdiode [, maxWaitTime][, blocking=1])` — 진행 중인 캡처에서 자극 시작 시점을 기다려요. 'Start' 없이 부르면 오류가 나요. `maxWaitTime` 기본값은 'Start'에 설정한 시간이고, `blocking=0`이면 아직 신호가 없을 때 빈 []를 돌려줘 나중에 다시 부를 수 있어요. `onsetTimeSecs`는 트리거 수준을 처음 넘은 시스템(GetSecs) 시간, `audiodata`는 타임스탬프 계산에 쓴 전처리된 행 벡터, `rawaudiodata`는 원본 캡처 데이터(모노 1행, 스테레오 2행, 값 범위 [-1, 1])예요.
- `oldLevel = PsychPhotodiode('TriggerLevel', pdiode [, newLevel])` — 트리거 임계 수준을 조회하거나 새로 설정해요. 범위는 0~1, 기본값은 최대 신호 강도의 10%인 0.1이에요.

[역주] 원문은 이 수준이 'GetResponse' 타임스탬프에 쓰인다고 적지만, 이 페이지에 정의된 하위 함수는 'WaitSignal'이에요. 어느 쪽이 맞는지는 미확인으로 남겨요.

- `newLevel = PsychPhotodiode('CalibrateTriggerLevel', pdiode [, window][, triggerMult])` — 트리거 임계 수준을 자동 보정해요. `window`를 생략하면 검은 배경 화면을 가정하고 3초 캡처해 가장 밝은 샘플의 `triggerMult`배(기본 20)로 수준을 정해요. `window`를 주면 창을 검게 만들어 3초, 밝은 흰색으로 만들어 3초 캡처한 뒤 어두운 최대값과 밝은 최대값의 가중 평균으로 정하며, `triggerMult`는 0.0~1.0 가중치로 기본값 0.5예요.
- `PsychPhotodiode('Stop', pdiode)` — 캡처를 가능한 한 빨리 멈춰요.
