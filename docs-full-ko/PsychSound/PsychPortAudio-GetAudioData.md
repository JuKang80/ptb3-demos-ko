# PsychPortAudio('GetAudioData') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetAudioData
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('GetAudioData') — 캡처한 오디오 데이터 가져오기](../../docs/PsychSound/PsychPortAudio-GetAudioData.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
[audiodata absrecposition overflow cstarttime] = PsychPortAudio('GetAudioData', pahandle [, amountToAllocateSecs][, minimumAmountToReturnSecs][, maximumAmountToReturnSecs][, singleType=0]);
```

오디오 장치로부터 캡처(녹음)된 오디오 데이터를 가져옵니다. `'pahandle'`은 데이터를 가져올 장치의 핸들입니다.

`'audiodata'`는 부동소수점 형식의 오디오 데이터 행렬입니다. 행렬의 각 행(row)은 하나의 사운드 채널을 반환하며, 각 열(column)은 각 채널의 한 샘플을 반환합니다. 반환되는 샘플은 `-1.0`에서 `+1.0` 범위이며, `0.0`은 무음(silence)을 뜻합니다. 이는 의도적으로 매우 제한된 인터페이스입니다. 최저 지연 시간(latency)과 최상의 타이밍을 얻기 위해 사용자가 최적의 형식과 샘플레이트 그대로의 오디오 데이터를 받아들이도록 설계되었으며, 이를 통해 드라이버가 비용이 큰 샘플레이트 변환, 샘플 형식 변환, 범위 검사 및 클리핑(clipping)에 드는 연산 시간과 지연 시간을 절약할 수 있습니다.

캡처 작업을 시작하기 전에 이 함수를 한 번 호출하여 주기적인 호출 사이에 캡처된 오디오 데이터를 저장할 내부 버퍼를 할당해야 합니다. 이때 요청하는 버퍼 크기(초 단위)를 `'amountToAllocateSecs'`로 제공합니다. 캡처가 시작된 뒤에는 내부 버퍼의 데이터를 `'audiodata'` 행렬로 비워 내기 위해 최소한 `'amountToAllocateSecs'`초마다 한 번씩 이 함수를 주기적으로 호출해야 합니다. 충분히 자주 호출하지 않으면 사운드 데이터가 유실됩니다!

- `'minimumAmountToReturnSecs'` (선택): 매 호출 시 반환할 녹음 데이터의 최소 분량(초)입니다. 드라이버는 최소한 그 시간(초)만큼의 사운드 데이터를 수집할 수 있을 때(또는 캡처 엔진이 정지되었을 때)에만 스크립트로 제어권을 돌려줍니다. 이 매개변수를 설정하지 않으면 드라이버는 즉시 반환하여 현재 사용 가능한 만큼의 사운드 데이터(사용 가능한 데이터가 없으면 빈 행렬 포함)를 돌려줍니다.
- `'maximumAmountToReturnSecs'` (선택): 반환되는 사운드 데이터의 분량을 특정 시간(초)으로 선택적으로 제한할 수 있습니다. 기본값으로는 현재 사용 가능한 데이터를 모두 반환합니다.

  `'minimumAmountToReturnSecs'`와 `'maximumAmountToReturnSecs'`를 모두 제공하고 두 값을 동일하게 설정하면(단, `'amountToAllocateSecs'` 버퍼 크기보다 훨씬 작게 설정해야 합니다!!), 항상 고정된 크기의 `'audiodata'` 행렬을 돌려받게 됩니다. 이는 스크립트 언어에서 후처리를 할 때 편리할 수 있으며 메모리 단편화(memory fragmentation)를 줄이거나 방지하는 데에도 도움이 될 수 있습니다.

- `'singleType'` (선택): `1`로 설정하면 `double()` 타입 대신 `single()` 타입의 사운드 데이터 행렬을 반환합니다. 기본값은 `double()` 타입 반환입니다. `single()` 타입 행렬은 최대 24비트 ADC 하드웨어까지 오디오 정밀도 손실 없이 `double()` 타입 행렬의 절반만큼만 메모리를 사용합니다.

### `'audiodata'` 외의 선택적 반환 인자 (Optional return arguments other than 'audiodata')

- `'absrecposition'`: 이 세션에서 녹음된 맨 첫 번째 샘플을 샘플 `0`으로 간주했을 때, 반환된 데이터 행렬의 첫 번째 열이 차지하는 절대 위치(샘플 단위)입니다. 이 카운트는 `PsychPortAudio('Start')`를 호출하여 새 캡처 세션을 시작할 때마다 초기화됩니다.

  이 함수를 호출할 때마다 녹음된 사운드 데이터의 새 청크(chunk)가 반환됩니다. `'absrecposition'`은 원한다면 모든 호출의 결과를 하나의 끊김 없는 녹음으로 이어 붙일 수 있도록 절대 행렬 열 인덱스를 제공합니다.

- `'overflow'`: 이 플래그가 `0`이면 모든 것이 정상적으로 처리되었음을 뜻합니다. `1`이면 이 함수를 충분히 자주 호출하지 못해 내부 녹음 버퍼의 용량을 초과했고, 그 결과 캡처된 사운드 데이터가 유실되었음(즉, 녹음에 공백이 생겼음)을 뜻합니다. 내부 버퍼를 처음 할당할 때는 `'GetAudioData'` 호출 사이에 녹음되는 모든 데이터를 여유 있게 저장할 수 있을 만큼 충분히 크게 할당하십시오. 예: 시행(trial) 루프에서 1초마다 한 번씩 이 루틴을 호출할 예정이라면 안전 여유를 두고 최소 2초 이상의 사운드 버퍼를 할당하십시오. 각 녹음의 최대 녹음 시간 상한을 알고 있다면 충분한 크기의 내부 버퍼를 할당한 뒤 녹음이 끝날 때 버퍼 전체를 한 번에 가져올 수도 있습니다.
- `'cstarttime'`: 이번 녹음의 맨 첫 번째 샘플이 하드웨어의 사운드 입력에 의해 캡처된 시스템 시각(초 단위)의 추정치입니다. 이 값은 사전에 실험 구성을 신중하게 캘리브레이션한 경우에만 밀리초 수준까지 신뢰할 수 있습니다!

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
