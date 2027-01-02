# PsychPortAudio('Stop') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-Stop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('Stop') — 오디오 재생·녹음 멈추기](../../docs/PsychSound/PsychPortAudio-Stop.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
[startTime endPositionSecs xruns estStopTime] = PsychPortAudio('Stop', pahandle [, waitForEndOfPlayback=0] [, blockUntilStopped=1] [, repetitions] [, stopTime]);
```

PortAudio 오디오 장치를 중지합니다. `'pahandle'`은 중지할 장치의 핸들입니다.

- `'waitForEndOfPlayback'`:
  - `1`로 설정하면 이 메서드는 오디오 스트림의 재생이 스스로 끝날 때까지 대기합니다. 이는 정해진 재생 길이가 있는 재생을 수행할 때만 의미가 있습니다. 무한 반복이 요청되어 있고(재생이 스스로 끝나지 않아 멈춤(hang)이 발생하므로) 이 호출이나 `'Start'` 함수에서 예약된 `'stopTime'`도 설정되지 않은 경우 이 플래그는 무시됩니다. 또한 순수 녹음 세션인 경우에도 이 설정은 무시됩니다.
  - `0`(기본값)으로 설정하면 모든 사운드가 재생을 마칠 때까지 기다리지 않고 재생 중지를 요청합니다. 하드웨어에 마무리하도록 정중하게 요청하는 방식이므로 이 호출 이후에도 수 밀리초 동안 사운드가 계속 재생될 수 있습니다.
  - `2`로 설정하면 가청 아티팩트 등이 생기더라도 사운드 하드웨어에서 가능한 한 빨리 재생 및/또는 캡처를 강제 중단(abort)하도록 요청합니다. 강제 중단이 일반 중지보다 더 빠른지 여부는 특정 하드웨어에 따라 다르지만, 드라이버는 하드웨어가 가능한 한 빨리 출력을 멈추도록 최선을 다합니다. 최악의 경우 하드웨어는 내부 버퍼에 저장되어 있는 사운드 데이터를 계속 재생하므로, 사운드 중지 지연 시간은 사운드를 가능한 한 빨리 시작할 때의 지연 시간과 같아집니다. 예를 들어 2세대 Intel MacBook Pro는 최적 조건(`buffersize = 64`, `frequency = 96000`, OS/X 10.4.10, 다른 사운드 앱 미실행)에서 약 `5`~`6` msec의 중지 지연을 보입니다.
  - `3`으로 설정하면 지금 즉시 재생을 중지하려고 시도하지 않습니다. 설정된 `'repetitions'` 횟수나 `'stopTime'`에 도달해 재생이 스스로 멈출 때까지 기다리기만 하려는 경우 이 설정을 사용할 수 있습니다. 또한 아무것도 기다리지 않고 `'repetitions'`나 `'stopTime'` 설정만 변경하는 용도로도 사용할 수 있습니다.

- `'blockUntilStopped'` (선택): 사운드 처리가 실제로 완전히 중지될 때까지 이 하위 함수가 대기할지(기본값 `1`), 아니면 중지만 예약한 뒤 최소 지연으로 즉시 반환할지(`0`)를 정의합니다. `'waitForEndOfPlayback'`이 `1`로 설정된 경우 `'blockUntilStopped'`는 의미가 없으며 함수는 중지가 완료될 때까지 항상 대기(block)합니다.
- `'stopTime'` (선택): 재생이 스스로 멈춰야 하는 특정 시스템 시각을 설정합니다. 마찬가지로 선택적 `'repetitions'` 설정은 재생이 스스로 멈출 반복 횟수를 변경합니다. 이 설정들을 사용하면 `'Start'` 또는 `'RescheduleStart'` 호출 시 지정한 동일한 설정을 재정의(override)할 수 있습니다.

### 반환 인자

- `'startTime'` (선택): 중지된 스트림이 실제로 재생 및/또는 녹음을 시작한 시점의 추정치를 반환합니다. 대기 모드로 `Start` 명령을 실행했을 때 반환되는 타임스탬프와 동일합니다.
- `'endPositionSecs'`: 최종 재생/녹음 위치(초)입니다.
- `'xruns'`: 버퍼 오버런(overrun) 또는 언더런(underrun) 횟수입니다. 재생 동작에 글리치가 없었다면 `0`이어야 하지만, 글리치 감지 알고리즘이 일부 유형의 글리치를 놓칠 수 있으므로 `0`이라고 해서 글리치가 전혀 없었다는 것을 보장하지는 않습니다.
- `'estStopTime'` (선택): 재생이 멈춘 것으로 추정되는 시각을 반환합니다.

`'blockUntilStopped'` 플래그를 `0`으로 설정한 경우 반환 인자들은 정의되지 않습니다(undefined).

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
