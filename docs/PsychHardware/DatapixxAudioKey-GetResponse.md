# DatapixxAudioKey('GetResponse') — 캡처된 오디오 데이터 가져오기

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`[audiodata, onsetTimeSecs] = DatapixxAudioKey('GetResponse'[, amountSecs=current][, blocking=1][, stopCapture=0]);`

실행 중인 캡처 작업에서 사용 가능한 캡처 오디오 데이터를 가져오려고 시도해요. `DatapixxAudioKey('CaptureNow')`로 캡처를 시작했거나, `DatapixxAudioKey('CaptureAtFlip')`로 특정 flipCount에 시작을 예약하고 그 Flip이 임박한 뒤, 즉 해당 Flip 명령이 이미 호출된 뒤에만 불러요. 너무 일찍 부르면 오류가 나요.

선택 인자 `amountSecs`는 정확히 그만큼 초 분량의 오디오 데이터를 반환하라고 드라이버에 요청해요. 기본값으로는 호출 시점에 사용 가능한 만큼을 반환해요. `amountSecs`를 지정했는데 요청한 양이 아직 없으면 선택 인자 `blocking` 플래그가 동작을 정해요. 1(기본값)이면 지정한 양이 사용 가능해질 때까지 기다리고, 0이면 빈 [] 반환값으로 돌아와 나중에 다시 시도할 수 있어요. 선택 인자 `stopCapture` 플래그를 1로 두면 오디오 캡처를 멈추고, 기본값 0이면 수동으로 멈추거나 스스로 멈출 때까지 캡처가 계속돼요.

`audiodata`는 캡처된 오디오 데이터의 벡터 또는 행렬이에요. 모노 녹음이면 1행, 스테레오 녹음 모드이면 오디오 채널마다 한 행씩 2행 행렬이에요. 각 값은 [-1 ; 1] 범위의 오디오 신호 샘플이에요.

`onsetTimeSecs`는 `DatapixxAudioKey('TriggerLevel')`로 정한 음량 수준을 처음 넘은 시점이 캡처 시작 후 몇 초인지예요. 예를 들어 참가자의 음성 반응 시작 때문일 수 있어요.

`readOffset`은 다음 호출에서 읽을 다음 샘플의 샘플 인덱스예요.

[역주] 호출 구문에는 반환값이 `audiodata`, `onsetTimeSecs` 두 개만 적혀 있는데 설명에는 `readOffset`도 나와요. `readOffset`이 실제로 반환되는지는 원문만으로 미확인이에요.
