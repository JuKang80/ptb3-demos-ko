# Datapixx('SetMicrophoneSource') — 오디오 입력 소스 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSource
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetMicrophoneSource', source [, gain]);`

Datapixx 오디오 입력 소스를 설정해요.

- `source`는 정수 두 값 중 하나예요. 1은 마이크, 2는 Audio In이에요.
- 오디오 입력 데이터는 Datapixx의 입력 커넥터 두 곳에서 얻을 수 있어요. "MIC IN" 잭은 2V 바이어스가 있는 고임피던스 마이크 입력으로, 저렴한 헤드셋에서 볼 수 있는 무전원 마이크용이에요. "Audio IN" 잭은 라인 레벨(1V RMS) 오디오 입력으로, 전원 마이크나 표준 라인 아웃(1V RMS) 오디오 장비 연결용이에요.
- `gain`은 입력 신호에 적용되는 증폭(1~1000)을 지정해요.
  - [역주] 원문은 "amplication"으로 적혀 있어요. amplification(증폭)의 오타로 보여요.
- 선택 인자 `gain`을 주지 않으면 기본값은 마이크 입력이 100, 라인 레벨 오디오 입력이 1이에요.

예제는 `DatapixxMicrophone*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetMicrophoneSchedule`
