# ResponsePixx — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ResponsePixx
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ResponsePixx — ResponsePixx 반응 버튼 박스 제어](../../docs/PsychHardware/ResponsePixx.md)

---

##### > Psychtoolbox > PsychHardware > DatapixxToolbox > DatapixxBasic

`ResponsePixx` — ResponsePixx 반응 버튼 박스를 제어하고 사용합니다.

이 함수를 통해 ResponsePixx 반응 박스 장치에서 버튼 이벤트를 기록할 수 있습니다. 버튼 반응 로깅의 시작과 중지, 그리고 버튼 조명 제어(켜기/끄기 및 밝기)는 즉시 수행하거나 `Screen('Flip')` 명령의 동작에 맞춰, 즉 시각 자극 시작 시점(onset)에 동기화하여 수행할 수 있습니다.

기본적으로 버튼 5개짜리 ResponsePixx 반응 박스를 지원합니다. 다른 버튼 개수가 필요하면 `'Open'` 하위 함수에서 `'nrButtons'` 매개변수를 지정하십시오.

이 코드는 Datapixx의 처음 16개 디지털 입력 핀을 스캔할 수 있으므로, 예를 들어 직접 제작한 반응 박스를 제어하는 등의 용도로 `nrButtons`를 최대 16까지 설정할 수 있습니다. 마지막 8개 입력 핀은 타임스탬프가 찍힌 버튼 조회에는 사용할 수 없으며, 대신 ResponsePixx 장치의 버튼 조명을 구동하는 데 사용됩니다.

주의: `'StartNow'`/`'StopNow'` 명령과 `'StartAtFlip'`/`'StopAtFlip'` 명령을 섞어 쓰지 마십시오. 동작은 할 수 있지만 잘못 사용하여 매우 "흥미로운" 버그를 만들어낼 여지가 있습니다.

시각 자극에 대한 반응 시간 측정은 Datapixx 시계 시간 기준 타임스탬프를 얻기 위해 `PsychDataPixx` 드라이버의 타임스탬프 로깅 함수를 참고하십시오. 일반적인 `Screen('Flip')` 또는 `PsychPortAudio`의 자극 시작 시점 타임스탬프를 사용해 호스트 시계 기준 `GetSecs` 시간으로 반응 시간(RT)을 계산할 수도 있으며, 이쪽이 더 편리할 수도 있습니다. 그러나 그렇게 할 경우에는 `ResponsePixx` 하위 함수 도움말과 `PsychDataPixx` 도움말 모두에서 시계 드리프트(clock drift) 보정을 통해 높은 정밀도를 얻는 방법에 대한 설명을 반드시 읽고 이해해야 합니다. 특히 `PsychDataPixx('GetPreciseTime')`과 `PsychDataPixx('BoxsecsToGetsecs')`를 살펴보십시오.

## 휴대용 ResponsePixx 장치의 버튼 매핑

버튼 벡터 원소 `[1,2,3,4,5]` == `[빨강(Red), 노랑(Yellow), 초록(Green), 파랑(Blue), 흰색(White)]`.

## 하위 함수 및 의미

### `Open`

```matlab
ResponsePixx('Open' [, numSamples=1000][, bufferBaseAddress=12e6][, nrButtons=5]);
```

버튼 반응 수집을 위해 ResponsePixx를 엽니다. DataPixx의 24비트 디지털 입력 포트를 구성하여 ResponsePixx 반응 버튼 박스의 버튼 반응을 수신하고 해당 박스의 버튼 조명을 구동하도록 설정하며, 디지털 입력에 버튼 디바운싱(debouncing)을 활성화합니다.

선택적 인자 `'numSamples'`는 기록할 버튼 전이(transition)의 최대 개수를 정의합니다. 생략하면 기본값은 `1000`입니다. `'bufferBasAddress'`(호출 구문의 `bufferBaseAddress`)를 제공하면 Datapixx 내부 로깅 버퍼의 메모리 시작 주소로 사용됩니다. 생략하면 기본값은 `12e6`입니다.

선택적 인자 `'nrButtons'`는 조회할 버튼의 개수를 정의합니다. DataPixx의 처음 16개 TTL 입력에 대해 최대 16개 버튼까지 지정할 수 있지만, 기본값은 현재 ResponsePixx 장치가 지원하는 최대치인 5개입니다.

이 함수는 반응 로깅을 시작하지 않습니다. 반응 수집을 시작하려면 `'StartNow'` 또는 `'StartAtFlip'` 하위 함수를 호출하고, 중지하려면 `'StopNow'` 또는 `'StopAtFlip'`을 호출하십시오.

### `Close`

```matlab
ResponsePixx('Close');
```

실행 중인 모든 로깅 작업을 중지한 뒤 ResponsePixx를 닫습니다. 버튼 조명을 비활성화하고 Datapixx의 디지털 입력 포트를 초기화합니다.

### `StartNow`

```matlab
[startTimeBox, startTimeGetSecs] = ResponsePixx('StartNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity]);
```

버튼 반응 수집을 즉시(즉, 시스템에서 가능한 최소 지연으로) 시작합니다. 새 반응을 로깅하기 전에 현재 저장된 모든 버튼 반응을 폐기하려면(예: 새 시행 시작 시) 선택적 `'clearLog'` 플래그를 `1`로 설정하십시오.

선택적 벡터 `'buttonLightState'`를 사용하여 버튼 조명의 켜짐/꺼짐 상태를 지정할 수 있습니다. 예를 들어 `buttonLightState = [0,1,0,0,1]`은 버튼 2와 5 내부의 조명을 켜고 버튼 1, 3, 4의 조명을 끕니다. 기본값에서는 버튼 조명 상태를 변경하지 않습니다. `0.0`에서 `1.0` 범위의 선택적 값 `'buttonLightIntensity'`는 버튼 조명의 밝기를 제어합니다.

수집이 실제로 시작된 시점의 Datapixx 시계 시간 타임스탬프를 `'startTimeBox'`로 반환합니다. 두 번째 선택적 반환 인자 `'startTimeGetSecs'`를 사용하면 동일한 타임스탬프를 Psychtoolbox `GetSecs()` 시간으로 매핑한 값을 얻을 수 있습니다. `GetSecs` 시간으로 보다 정밀하게 사후(post-hoc) 매핑하려면 `PsychDataPixx`의 적절한 매핑 함수로 `'startTimeBox'` 타임스탬프를 Psychtoolbox `GetSecs()` 시간으로 변환할 수 있습니다(`help PsychDataPixx` 참고).

저장된 반응 로그를 지우거나 버튼 조명 상태만 변경하고 싶다면, 로깅이 이미 시작된 상태에서도 이 함수를 여러 번 호출할 수 있습니다.

### `StartAtFlip`

```matlab
ResponsePixx('StartAtFlip' [, flipCount=next][, clearLog=0][, buttonLightState][, buttonLightIntensity]);
```

미래의 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령의 시각 자극 시작 시점에 동기화하여 반응 수집 시작을 예약합니다.

첫 번째 선택적 매개변수 `'flipCount'`를 제외한 모든 매개변수는 `ResponsePixx('StartNow', ...)`와 동일합니다. `'flipCount'`는 어느 `Screen('Flip')`에서 수집을 시작할지 정의합니다. 생략하거나 `0` 또는 `[]`로 설정하면 다음 Flip 명령에서 수집이 시작됩니다. 그렇지 않으면 지정된 `'flipCount'`에 해당하는 Flip 명령에서 시작됩니다. 현재 `flipCount`는 `PsychDatapixx('FlipCount')`로 조회할 수 있습니다.

예시: `flipCount = PsychDatapixx('FlipCount') + 10;`으로 설정하면 지금부터 10번째 Flip 명령 호출 시점에 수집이 시작됩니다.

수집이 미래에 발생하고 타임스탬프도 미래에만 얻을 수 있으므로, 이 함수는 시작 타임스탬프를 반환하지 않습니다.

### `StopNow`

```matlab
[stopTimeBox, stopTimeGetSecs] = ResponsePixx('StopNow' [, clearLog=0][, buttonLightState][, buttonLightIntensity]);
```

버튼 반응 수집을 즉시(즉, 시스템에서 가능한 최소 지연으로) 중지합니다. 선택적 인자의 의미는 `'StartNow'`를 참고하십시오.

저장된 반응 로그를 지우거나 버튼 조명 상태만 변경하고 싶다면, 로깅이 이미 중지된 상태에서도 이 함수를 여러 번 호출할 수 있습니다.

### `StopAtFlip`

```matlab
ResponsePixx('StopAtFlip' [, flipCount=next][, clearLog=0][, buttonLightState][, buttonLightIntensity]);
```

미래의 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령의 시각 자극 시작 시점에 동기화하여 반응 수집 중지를 예약합니다. 매개변수의 의미는 `'StartAtFlip'`을 참고하십시오.

### `GetLoggedResponses`

```matlab
[buttonStates, transitionTimesSecs, underflows] = ResponsePixx('GetLoggedResponses' [, numberResponses=current][, blocking=1][, timeout=inf]);
```

실행 중인 로깅 작업에서 기록된 버튼 반응을 가져오려고 시도합니다. 이 함수는 `ResponsePixx('StartNow')`로 로깅이 이미 시작되었거나, `ResponsePixx('StartAtFlip')`으로 특정 `flipCount`에 시작이 예약되어 있고 해당 Flip이 임박했을 때(즉, 해당 Flip 명령을 이미 호출한 뒤)에만 호출하십시오. 너무 일찍 호출하면 오류가 발생합니다.

선택적 인자 `'numberResponses'`는 드라이버가 정확히 `'numberResponses'`개의 버튼 전이를 반환하도록 요청합니다. 기본적으로는 호출 시점에 사용 가능한 만큼 모두 반환합니다. `'numberResponses'`를 지정했으나 요청한 수량이 아직 준비되지 않은 경우, 선택적 `'blocking'` 플래그가 동작을 결정합니다. `1`(기본값)로 설정하면 지정된 수량이 준비될 때까지 드라이버가 대기합니다. `0`으로 설정하면 나중에 다시 시도할 수 있도록 빈 `[]` 반환 인자를 돌려줍니다. `'blocking'`이 설정된 경우 드라이버는 최대 `'timeout'`초 동안 응답을 기다린 뒤 그래도 반환합니다. 기본 타임아웃은 무한(`inf`)입니다.

`'buttonStates'`는 `n×5` 행렬입니다. `n`번째 행은 `n`번째 버튼 상태 전이 이후의 버튼 상태를 부호화합니다. 각 열은 개별 버튼의 눌림/놓임 상태를 부호화하며, 즉 `j`번째 열이 `j`번째 버튼의 상태를 나타냅니다. `0` = 버튼 놓임, `1` = 버튼 눌림입니다. 버튼을 눌렀다가 놓으면 버튼 전이 행이 두 개 생성됩니다. 하나는 버튼을 누른 뒤의 `buttonState`, 두 번째는 버튼을 놓은 뒤의 상태입니다. ResponsePixx는 디바운싱 알고리즘을 사용하여 30ms 시간 창 내의 여러 전이를 걸러냅니다.

`'transitionTimesSecs'`는 해당 버튼 상태가 변경된 시점의 Datapixx 시계 시간 타임스탬프 벡터입니다. `i`번째 원소는 해당 시점의 버튼 상태 변화로 인해 `'buttonStates'`의 `i`번째 원소가 기록된 시각에 대응합니다. 원할 경우 이러한 박스 타임스탬프를 `GetSecs()` 타임스탬프로 매핑하는 방법은 `help PsychDataPixx`를 참고하십시오.

`'underflows'`는 로깅 버퍼가 언더플로(underflow)한 횟수입니다. 이는 버튼 이벤트가 손실되었거나 손상되었음을 나타냅니다. `'GetLoggedResponses'` 두 호출 사이에 피험자가 이벤트 버퍼 용량보다 많은 버튼을 눌렀을 때만 발생해야 합니다. 버퍼 크기는 `'Open'` 시점에 `'numSamples'` 매개변수로 선택할 수 있으며, 기본값은 넉넉한 1000개의 버튼 이벤트입니다.

### `GetButtons`

```matlab
[buttonStates, boxTimeSecs, getsecsTimeSecs] = ResponsePixx('GetButtons');
```

반응 박스 버튼 상태를 즉시 조회합니다. 현재 상태를 `'buttonStates'`에, 조회 시점의 박스 시간 및 `GetSecs` 시간 타임스탬프를 `'boxTimeSecs'`와 `'getsecsTimeSecs'`에 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/DatapixxToolbox/DatapixxBasic/ResponsePixx.m`
