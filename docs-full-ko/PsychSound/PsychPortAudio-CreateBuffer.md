# PsychPortAudio('CreateBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-CreateBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('CreateBuffer') — 동적 오디오 재생 버퍼 생성](../../docs/PsychSound/PsychPortAudio-CreateBuffer.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
bufferhandle = PsychPortAudio('CreateBuffer' [, pahandle], bufferdata);
```

PortAudio 오디오 장치용 새 동적 오디오 데이터 재생 버퍼를 생성하고 초기 데이터로 채웁니다.

새 버퍼의 핸들 `'bufferhandle'`을 반환합니다. `'pahandle'`은 버퍼를 채울 대상 장치의 선택적 핸들입니다.

`'bufferdata'`는 `double()` 또는 `single()` 형식의 오디오 데이터 행렬입니다. 행렬의 각 행(row)은 하나의 사운드 채널을, 각 열(column)은 각 채널의 한 샘플을 지정합니다. 부동소수점 값만 지원됩니다. 샘플 값은 `-1.0`에서 `+1.0` 범위여야 하며, `0.0`은 무음(silence)을 뜻합니다. 이는 의도적으로 매우 제한된 인터페이스입니다. 최저 지연 시간(latency)과 최상의 타이밍을 얻기 위해 사용자가 최적의 형식과 샘플레이트에 정확히 맞춘 오디오 데이터를 제공하도록 설계되었으며, 이를 통해 드라이버가 비용이 큰 샘플레이트 변환, 샘플 형식 변환, 범위 검사 및 클리핑(clipping)에 드는 연산 시간과 지연 시간을 절약할 수 있습니다.

`PsychPortAudio('RefillBuffer')` 호출로 언제든지 버퍼를 다시 채울 수 있습니다. 더 이상 사용하지 않는 버퍼는 `PsychPortAudio('DeleteBuffer')` 호출로 삭제할 수 있습니다.

실제 오디오 재생을 위해 `PsychPortAudio('AddToSchedule')` 호출로 이 버퍼를 오디오 재생 스케줄에 연결할 수 있습니다.

동일한 버퍼를 여러 오디오 장치에 동시에 연결하여 사용하거나, 하나 이상의 재생 스케줄 안에서 여러 번 사용할 수 있습니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [GetStatus](PsychPortAudio-GetStatus.md)
