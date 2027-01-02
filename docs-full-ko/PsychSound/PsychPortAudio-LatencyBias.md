# PsychPortAudio('LatencyBias') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-LatencyBias
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('LatencyBias') — 오디오 지연 바이어스 설정·조회](../../docs/PsychSound/PsychPortAudio-LatencyBias.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
oldbias = PsychPortAudio('LatencyBias', pahandle [,biasSecs]);
```

장치 `'pahandle'`의 오디오 출력 지연 바이어스(latency bias)를 초 단위로 `'biasSecs'`로 설정하거나 기존 바이어스 값을 반환합니다. 이 설정이 적용되려면 장치가 열려 있어야 하며, 장치를 다시 열 때마다 `0`으로 초기화됩니다. PsychPortAudio는 타이밍을 정확하게 맞추기 위해 오디오 출력 장치의 예상 지연 시간 값을 계산합니다. 어떤 이유로 이 지연 시간 값이 약간 어긋난다면, 이 함수로 바이어스 값을 제공해 계산된 값을 보정할 수 있습니다.

이 `'biasSecs'` 설정은 장치가 단방향(simplex) 모드(재생 *또는* 캡처 중 하나)로 구성된 경우 오디오 재생이나 오디오 캡처 중 해당 작업에 적용됩니다. 장치가 동시 캡처와 재생을 위한 전이중(full-duplex) 모드로 열린 경우에는 바이어스 값이 재생 타이밍과 타임스탬프에만 적용되고 캡처 타이밍과 타임스탬프에는 적용되지 않는다는 점에 유의하십시오!

지연 시간에 대한 더 심층적인 설명은 `PsychPortAudio` 온라인 도움말을 참고하십시오.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
