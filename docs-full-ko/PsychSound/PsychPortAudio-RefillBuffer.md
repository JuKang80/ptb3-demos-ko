# PsychPortAudio('RefillBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-RefillBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('RefillBuffer') — 재생 버퍼 일부 다시 채우기](../../docs/PsychSound/PsychPortAudio-RefillBuffer.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
PsychPortAudio('RefillBuffer', pahandle [, bufferhandle=0], bufferdata [, startIndex=0]);
```

PortAudio 오디오 장치의 오디오 데이터 재생 버퍼 일부를 다시 채웁니다.

- `'pahandle'`: 버퍼를 채울 대상 장치의 핸들입니다.
- `'bufferhandle'`: 버퍼의 핸들입니다. `'FillBuffer'`를 통해 생성되고 접근되는 표준 버퍼를 사용하려면 핸들로 `0`을 지정하십시오.
- `'bufferdata'`: `double()` 또는 `single()` 형식의 오디오 데이터 행렬입니다. 행렬의 각 행(row)은 하나의 사운드 채널을, 각 열(column)은 각 채널의 한 샘플을 지정합니다. 부동소수점 값만 지원됩니다. 샘플 값은 `-1.0`에서 `+1.0` 범위여야 하며, `0.0`은 무음(silence)을 뜻합니다. 이는 의도적으로 매우 제한된 인터페이스입니다. 최저 지연 시간(latency)과 최상의 타이밍을 얻기 위해 사용자가 최적의 형식과 샘플레이트에 정확히 맞춘 오디오 데이터를 제공하도록 설계되었으며, 이를 통해 드라이버가 비용이 큰 샘플레이트 변환, 샘플 형식 변환, 범위 검사 및 클리핑(clipping)에 드는 연산 시간과 지연 시간을 절약할 수 있습니다.

  행렬 대신 오디오 버퍼의 `bufferhandle`을 `'bufferdata'`로 전달할 수도 있습니다. 이 버퍼는 사전에 `PsychPortAudio('CreateBuffer', ...)`로 생성되어 있어야 하며, 그 내용은 행렬을 전달할 때와 동일한 제약 조건을 만족해야 합니다. 해당 버퍼의 내용이 표준 오디오 버퍼로 복사되므로, 원한다면 복사 후 원본 버퍼를 안전하게 삭제해도 됩니다.

- `'startIndex'` (선택): 버퍼 내에서 다시 채우기를 시작할 첫 번째 샘플 프레임을 정의합니다. 기본적으로 다시 채우기는 버퍼의 맨 처음(샘플 프레임 `0`)에서 시작합니다. `'startIndex'`를 사용하면 지정한 오프셋에서 다시 채우기를 시작할 수 있습니다.

`'RefillBuffer'`는 기존 버퍼의 크기를 변경할 수 없다는 점에 유의하십시오. 현재 버퍼 용량이 허용하는 것보다 더 많은 데이터를 채울 수는 없습니다. 더 많은 사운드를 추가하려면 `'FillBuffer'`를 사용하거나 적절한 용량의 새 버퍼를 생성해야 합니다.

`'RefillBuffer'`는 버퍼가 현재 재생 중인 경우에도 언제든지 사용할 수 있어 실행 중 실시간(on-the-fly)으로 내용을 교체할 수 있습니다. 그러나 현재 재생 중인 구간을 피하도록 주의해야 하며, 그렇지 않으면 오디오 아티팩트(잡음)가 들리게 됩니다. 글리치 없이 오디오 콘텐츠를 스트리밍하려면 대신 `'FillBuffer'` 하위 함수의 `'streamingrefill'` 옵션을 사용하는 것이 좋습니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [GetStatus](PsychPortAudio-GetStatus.md)
