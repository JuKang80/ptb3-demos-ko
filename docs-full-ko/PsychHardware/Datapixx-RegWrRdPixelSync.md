# Datapixx('RegWrRdPixelSync') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRdPixelSync
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('RegWrRdPixelSync') — 지정 픽셀 시퀀스에서 쓰고 다시 읽기](../../docs/PsychHardware/Datapixx-RegWrRdPixelSync.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
isTimeout = Datapixx('RegWrRdPixelSync', pixelSequence [, timeout=255]);
```

지정된 픽셀 시퀀스(pixel sequence)가 비디오 디스플레이에 나타날 때 로컬 레지스터 캐시(register cache)의 변경 사항을 Datapixx에 기록한 다음, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 들입니다. 이는 비디오 프레임의 특정 위치에 마이크로초 단위로 동기화하여 Datapixx 레지스터를 기록하고, 해당 픽셀이 지나간 뒤까지 프로그램 실행을 일시 중지하는 좋은 방법입니다. 모든 Datapixx `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰기를 수행하고, 모든 Datapixx `Get*` 함수는 이 로컬 레지스터 캐시에서 빠르게 읽기를 수행합니다. `RegWrRdPixelSync`는 캐시된 이러한 레지스터 변경 사항을 USB를 통해 Datapixx로 다시 기록한 뒤, USB를 통해 Datapixx 레지스터의 최신 스냅샷이 반환되기를 기다립니다. 캐시 쓰기(writeback) USB 메시지는 즉시 전송되지만, Datapixx 자체는 지정된 픽셀 시퀀스가 제시될 때까지 기다렸다가 레지스터를 기록합니다.

- `pixelSequence`: 8비트 픽셀 값으로 구성된 2차원 배열입니다. 각 열은 시퀀스 내 한 픽셀의 RGB 값을 담습니다. 시퀀스는 1개에서 8개까지의 픽셀을 포함할 수 있습니다. 배열은 반드시 빨강, 초록, 파랑(red, green, blue) 픽셀 성분 각각에 해당하는 3개의 행을 가져야 합니다. 예를 들어 `[255 0; 0 255; 0 0]`을 전달하면 빨강-초록 픽셀 쌍이 표시될 때까지 대기합니다.

디스플레이의 감마(gamma) 설정이 프레임 버퍼와 디스플레이 사이에서 픽셀 값을 변환할 수 있다는 점에 유의하십시오. 프레임 버퍼에 픽셀 시퀀스를 그렸을 때 실제로 디스플레이로 전송되는 픽셀 값이 무엇인지 다시 읽으려면 `GetVideoLine` 함수를 사용하십시오. `GetVideoLine`이 반환하는 픽셀 값이 `pixelSequence`에 사용해야 하는 값입니다.

- `timeout`: Datapixx가 USB 트래픽 처리를 계속하기 전에 대기할 최대 비디오 프레임 수(`0`–`65535`)입니다. 지정된 픽셀 시퀀스가 표시되지 않은 채 타임아웃에 도달하면, `isTimeout` 반환값이 참(`true`)이 되고 `GetVideoStatus`가 반환하는 `pixelSyncTimeout` 필드도 참(`true`)이 됩니다.

`RegWrRdPixelSync`는 대상 픽셀 시퀀스가 지나간 뒤 레지스터가 다시 읽혀졌거나 타임아웃이 발생했을 때 반환합니다.

### 관련 항목 (See also)

`RegWrRd`, `RegWrRdVideoSync`, `RegWrPixelSync`, `GetVideoStatus`
