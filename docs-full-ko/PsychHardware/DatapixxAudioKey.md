# DatapixxAudioKey — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DatapixxAudioKey — DataPixx 오디오 키/보이스 키 드라이버](../../docs/PsychHardware/DatapixxAudioKey.md)

---

##### > Psychtoolbox > PsychHardware > DatapixxToolbox > DatapixxBasic

`DatapixxAudioKey` — DataPixx 오디오 키/보이스 키(audio-key/voice-key)의 프로토타입 구현입니다.

Datapixx로부터 오디오를 녹음할 수 있으며, 선택적으로 시각 자극 제시 시점(onset)과 동기화하거나 오디오 신호의 시작 시점을 단순하면서도 정밀하게 타임스탬프로 기록할 수 있습니다.

이 함수는 실험적인 개념 증명(proof-of-concept) 프로토타입입니다. 향후 베타 릴리스에서 이름, 동작 및 인터페이스가 예고 없이 변경될 수 있습니다.

## 하위 함수와 그 의미

```matlab
DatapixxAudioKey('Open' [, sampleRate][, lrMode][, inputJack][, inputGain]);
```

- 녹음을 위해 오디오 시스템을 엽니다. 실행 중인 모든 오디오 획득 작업을 중지합니다. 오디오 샘플링은 8000 Hz와 96kHz 사이의 선택적 `sampleRate`와 지정된 오디오 입력 채널 수 `lrMode`(0 = 모노: 좌우 채널 평균, 1 = 왼쪽 채널만, 2 = 오른쪽 채널만, 3 = 스테레오)로 수행됩니다. 선택적으로 오디오 입력으로 `inputJack`(1 = 마이크, 2 = 라인 입력(Line-In))을, 입력 증폭기 이득으로 `inputGain`을 선택할 수 있습니다. `inputJack`을 지정하지 않고 미리 선택된 입력도 없는 경우, `inputJack`의 기본값은 마이크 입력이 됩니다.

```matlab
DatapixxAudioKey('Close');
```

- 실행 중인 모든 획득 작업을 중지한 뒤 오디오 서브시스템을 닫습니다.

```matlab
[startTimeBox, startTimeGetSecs] = DatapixxAudioKey('CaptureNow' [, maxDurationSecs=30][, startOffsetSecs=0][,bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);
```

- 오디오 캡처를 즉시(즉, 시스템에서 가능한 최소 지연으로) 시작하고, `startOffsetSecs`를 반영하여 캡처가 실제로 시작되었거나 시작될 시점의 Datapixx 클록 시간 타임스탬프인 `startTimeBox`를 반환합니다. 두 번째 선택적 반환 인자인 `startTimeGetSecs`를 사용하여 동일한 타임스탬프를 Psychtoolbox `GetSecs()` 시간으로 매핑된 값으로 얻을 수도 있습니다. `GetSecs` 시간으로의 더 정밀한 매핑이 필요하다면, `PsychDataPixx`의 적절한 매핑 함수를 사용하여 `startTimeBox` 타임스탬프를 Psychtoolbox `GetSecs()` 시간으로 변환할 수 있습니다(`help PsychDataPixx` 참고).

선택적 인자 `startOffsetSecs`를 사용하면 캡처 작업의 시작을 `startOffsetSecs`초만큼 지연할 수 있습니다. 선택적 인자 `maxDurationSecs`를 사용하면 오디오 캡처 작업 지속 시간의 상한을 정의할 수 있습니다. 작업은 지정된 초가 지나면 자동으로 중지됩니다. 기본적으로 캡처는 30초 동안 실행됩니다. 안정성과 효율성을 위해 가능하면 합리적인 상한을 지정하는 것이 좋습니다. `bufferBaseAddress`는 캡처용 오디오 버퍼의 메모리 시작 주소이며, `numBufferFrames`는 버퍼의 크기입니다. 자세한 내용은 `"Datapixx SetAudioSchedule?"`를 참고하십시오. 가능하면 기본 설정을 그대로 두십시오.

```matlab
DatapixxAudioKey('CaptureAtFlip'[, flipCount=next][, maxDurationSecs=30][, startOffsetSecs=0][,bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);
```

- 향후 호출될 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령의 시각 자극 제시 시점에 동기화하여 오디오 캡처 시작을 예약합니다. 첫 번째 선택적 매개변수 `flipCount`를 제외한 모든 매개변수는 `DatapixxAudioKey('CaptureNow', ...)`와 동일합니다. `flipCount`는 어느 `Screen('Flip')`에서 오디오 캡처를 시작할지를 정의합니다. 생략하거나 0 또는 `[]`로 설정하면 다음 `Flip` 명령에 의해 캡처가 트리거됩니다. 그렇지 않으면 지정된 `flipCount`에 해당하는 `Flip` 명령에 의해 트리거됩니다. 현재 `flipCount`는 `PsychDatapixx('FlipCount')`로 조회할 수 있습니다.

예시: `flipCount = PsychDatapixx('FlipCount') + 10;`으로 설정하면 지금부터 10번째 `Flip` 명령 호출 시 오디오 캡처가 시작됩니다.

캡처가 미래 시점에 발생하므로 타임스탬프도 미래에만 알 수 있기 때문에, 이 함수는 캡처 시작 타임스탬프를 반환하지 않습니다.

```matlab
[audiodata, onsetTimeSecs] = DatapixxAudioKey('GetResponse'[, amountSecs=current][, blocking=1][, stopCapture=0]);
```

- 실행 중인 캡처 작업에서 사용 가능한 캡처 오디오 데이터를 가져옵니다. 이 함수는 반드시 `DatapixxAudioKey('CaptureNow')`로 캡처 작업이 시작되었거나 `DatapixxAudioKey('CaptureAtFlip')`으로 특정 `flipCount`에 시작이 예약되어 해당 `Flip`이 임박한 이후(즉, 해당 `Flip` 명령이 이미 호출된 이후)에만 호출하십시오. 너무 일찍 호출하면 오류가 발생합니다.

선택적 인자 `amountSecs`는 드라이버에 정확히 `amountSecs` 분량의 오디오 데이터를 반환하도록 요청합니다. 기본적으로는 호출 시점에 사용 가능한 모든 데이터를 반환합니다. `amountSecs`가 지정되었으나 요청한 분량이 아직 준비되지 않은 경우, 선택적 `blocking` 플래그가 동작을 결정합니다. 1(기본값)로 설정하면 드라이버는 지정된 분량이 준비될 때까지 대기합니다. 0으로 설정하면 나중에 다시 시도할 수 있도록 빈 반환 인자 `[]`를 반환합니다. 선택적 `stopCapture` 플래그를 1로 설정하면 오디오 캡처를 중지하며, 기본값인 0은 수동으로 중지하거나 자체적으로 종료될 때까지 캡처를 계속 실행합니다.

`audiodata`는 캡처된 오디오 데이터의 벡터 또는 행렬입니다. 모노 녹음에서는 1행이며, 스테레오 녹음 모드에서는 2행 행렬(각 오디오 채널당 1행)입니다. 각 값은 `[-1 ; 1]` 범위의 오디오 신호 샘플입니다.

`onsetTimeSecs`는 오디오 캡처 시작 이후 특정 음량 수준(`DatapixxAudioKey('TriggerLevel')`로 설정된 값)을 처음으로 초과한 시점까지의 시간입니다(예: 피험자의 음성 반응 시작).

`readOffset`은 이 함수를 다음에 호출할 때(호출이 있는 경우) 읽게 될 다음 샘플의 샘플 인덱스입니다.

```matlab
oldLevel = DatapixxAudioKey('TriggerLevel' [, newLevel]);
```

- `DatapixxAudioKey('GetResponse')`에서 오디오 신호 시작 시점 타임스탬핑에 사용하는 기존 트리거 임계값(threshold)을 반환하고, 선택적으로 새 임계값을 설정합니다.

`oldLevel`은 현재/기존 수준입니다. `newLevel`은 선택적인 새 수준입니다. 수준은 0에서 1 사이의 값일 수 있으며, 기본값은 최대 신호 강도의 10%에 해당하는 0.1입니다.

```matlab
DatapixxAudioKey('AutoTriggerLevel', silenceSecs);
```

- 오디오 시작 시점 타임스탬핑을 위한 트리거 임계값을 자동 선택합니다. 오디오 캡처가 시작된 직후에는 실제 신호가 아니라 마이크/증폭기 등의 잡음(noise)만 녹음되는 무음(silence) 구간이 있어야 합니다. 이 무음 구간의 최소 지속 시간을 `silenceSecs` 매개변수로 제공해야 합니다(예: 녹음 시작 시 1.5초의 무음이 보장되는 경우 `1.5`). 녹음 도중 이 함수는 해당 무음 구간을 사용하여 무음 블록에서 가장 큰 샘플보다 10% 더 큰 최적의 트리거 수준을 계산한 뒤, 자동 선택된 그 수준으로 `DatapixxAudioKey('TriggerLevel')`을 호출한 것처럼 해당 트리거 수준을 적용합니다.

```matlab
DatapixxAudioKey('StopCapture');
```

- 가능한 한 빨리 오디오 캡처를 중지합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/DatapixxToolbox/DatapixxBasic/DatapixxAudioKey.m`
