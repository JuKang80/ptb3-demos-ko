# PsychPortAudio('FillBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-FillBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('FillBuffer') — 재생 버퍼에 오디오 데이터 채우기](../../docs/PsychSound/PsychPortAudio-FillBuffer.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
[underflow, nextSampleStartIndex, nextSampleETASecs] = PsychPortAudio('FillBuffer', pahandle, bufferdata [, streamingrefill=0][, startIndex=Append]);
```

PortAudio 오디오 장치의 오디오 데이터 재생 버퍼를 채웁니다. `'pahandle'`은 버퍼를 채울 대상 장치의 핸들입니다.

`'bufferdata'`는 일반적으로 `double()` 또는 `single()` 형식의 오디오 데이터 행렬입니다. 행렬의 각 행(row)은 하나의 사운드 채널을, 각 열(column)은 각 채널의 한 샘플을 지정합니다. 부동소수점 값만 지원됩니다. 샘플 값은 `-1.0`에서 `+1.0` 범위여야 하며, `0.0`은 무음(silence)을 뜻합니다. 이는 의도적으로 매우 제한된 인터페이스입니다. 최저 지연 시간(latency)과 최상의 타이밍을 얻기 위해 사용자가 최적의 형식과 샘플레이트에 정확히 맞춘 오디오 데이터를 제공하도록 설계되었으며, 이를 통해 드라이버가 비용이 큰 샘플레이트 변환, 샘플 형식 변환, 범위 검사 및 클리핑(clipping)에 드는 연산 시간과 지연 시간을 절약할 수 있습니다.

행렬 대신 오디오 버퍼의 `bufferhandle`을 `'bufferdata'`로 전달할 수도 있습니다. 이 버퍼는 사전에 `PsychPortAudio('CreateBuffer', ...)`로 생성되어 있어야 하며, 그 내용은 행렬을 전달할 때와 동일한 제약 조건을 만족해야 합니다. 해당 버퍼의 내용이 표준 오디오 버퍼로 복사되므로, 원한다면 복사 후 원본 버퍼를 안전하게 삭제해도 됩니다.

- `'streamingrefill'` (선택): `1`로 설정하면 재생이 활성화된 상태에서 드라이버가 즉시 버퍼를 다시 채우도록 요청합니다. 이미 버퍼에 들어 있는 오디오 데이터 뒤에 새 오디오 데이터를 이어 붙이는(append) 개념으로 이해할 수 있으며, 스트리밍 재생이나 실시간 오디오 피드백 루프를 만드는 데 유용합니다. 그러나 현재 구현은 실제로 오디오 데이터를 뒤에 덧붙이는 것이 아니라 이미 재생된 오디오 데이터를 새 데이터로 교체합니다. 따라서 실제로 재생된 양보다 더 많은 데이터를 채우려 하면 충분한 저장 공간이 확보될 때까지 이 함수가 대기합니다. `'streamingrefill'` 플래그를 `2`로 설정하면 충분한 버퍼 공간이 확보될 때까지 기다리지 않고 항상 즉시 버퍼를 채웁니다(가청 잡음이나 일부 사운드 데이터 덮어쓰기가 발생하더라도 대기하지 않습니다). 이는 매우 특수한 일부 오디오 피드백 기법에 유용하므로 자신이 무엇을 하는지 정확히 아는 경우에만 사용하십시오.

  전체 버퍼 용량보다 더 많은 데이터를 채우려 하면 실패합니다.

  기본값은 스트리밍 리필을 수행하지 않는 것, 즉 재생이 중지된 상태에서 버퍼를 한꺼번에 채우는 것입니다. 이러한 일괄 채우기를 수행하면 `'SetLoop'` 하위 함수로 설정해 둔 재생 루프 설정도 새로 채워진 버퍼의 전체 크기로 재설정됩니다.

- `'startIndex'` (선택): `'streamingrefill'` 플래그가 0이 아니고 선택적 `'startIndex'` 인자가 제공되면, 지정된 선형 샘플 인덱스 `'startIndex'` 위치에서 버퍼 다시 채우기가 수행됩니다. 이 인자를 생략하면 현재 사운드 버퍼 내용의 끝에 새 데이터가 추가됩니다. 스트리밍 리필이 요청되지 않은 경우 `'startIndex'` 인자는 무시됩니다.

선택적으로 이 함수는 다음 값들을 반환합니다:

- `'underflow'`: 플래그 값입니다. `1`이면 제때 버퍼를 다시 채우지 못해 오디오 버퍼 언더플로(underflow)가 발생했음을 의미합니다. 즉, 재생 중 가청 글리치(glitch)가 발생했고 이후 재생 타이밍이 틀어졌음을 뜻합니다.
- `'nextSampleStartIndex'`: 재생 시작 이후의 절대 샘플 기준 인덱스로, 이번 `'FillBuffer'` 호출에서 추가한 마지막 샘플 바로 다음에 이어질 샘플(즉, 다음 연속 `'FillBuffer'` 호출의 첫 번째 샘플)의 인덱스입니다.
- `'nextSampleETASecs'`: 재생이 실행 중이 아닐 때는 정의되지 않은 값(`NaN`)입니다. 스트리밍 리필 중에는 인덱스 `'nextSampleStartIndex'`에 해당하는 샘플의 예측 오디오 시작 시각(초)을 담습니다. 단, 버퍼가 매우 커서 아주 먼 미래에 재생될 샘플을 포함하고 있다면 이 예측값에 예측 오차가 누적될 수 있다는 점에 유의하십시오.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
