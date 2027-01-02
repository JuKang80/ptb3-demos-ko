# PsychPortAudio('AddToSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-AddToSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('AddToSchedule') — 오디오 재생 스케줄에 항목 추가](../../docs/PsychSound/PsychPortAudio-AddToSchedule.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
[success, freeslots] = PsychPortAudio('AddToSchedule', pahandle [, bufferHandle=0][, repetitions=1][, startSample=0][, endSample=max][, UnitIsSeconds=0][, specialFlags=0]);
```

오디오 장치 `'pahandle'`의 기존 오디오 재생 스케줄에 새 항목을 추가합니다.

이 스케줄은 사전에 `'UseSchedule'` 호출을 통해 생성되고 활성화되어 있어야 합니다. 이 함수는 새 항목 추가 성공 여부를 반환 인자 `'success'`(`1`=성공, `0`=실패)로 반환하고, 남은 빈 슬롯 수를 `'freeslots'`로 반환합니다. 스케줄이 가득 차면 항목 추가가 실패할 수 있습니다. 재생이 실행 중이라면 잠시 후 다시 시도하면 됩니다. 재생이 진행되면서 결국 스케줄의 슬롯을 최소 하나 이상 소비하고 비우기 때문입니다. 재생이 정지된 상태에서 이 실패가 발생했다면 `'UseSchedule'`을 적절히 호출해 더 큰 크기로 스케줄을 다시 할당해야 합니다.

스케줄의 재생/처리가 자연 종료되거나 stop 함수를 통해 재생을 중지(`'Stop'`)한 뒤에는 스케줄을 비우거나 다시 활성화하고 새로 작성해야 합니다. 그렇지 않으면 다음 `'Start'` 호출 시 결과가 정의되지 않을 수 있습니다. `'UseSchedule'`을 `enableFlag` 값 `2` 또는 `3`으로 호출하면 크기를 재할당하지 않고도 스케줄을 효율적으로 비우거나 다시 활성화할 수 있습니다.

다음 선택적 매개변수를 사용하여 스케줄의 새 슬롯을 정의할 수 있습니다:

- `'bufferHandle'`: 이 슬롯을 재생할 때 사용할 오디오 버퍼의 핸들입니다. 기본값 `0`은 `'FillBuffer'` 호출로 생성된 표준 오디오 버퍼를 재생합니다.
- `'repetitions'`: 이 슬롯의 재생을 몇 번 반복할지 지정합니다. 양의 소수(fractional positive) 값이 허용되며, 값 `0`(즉, 무한 반복)은 이 드라이버 릴리스에서 허용되지 않습니다.
- `'startSample'` 및 `'endSample'`: 재생 루프, 즉 재생을 제한할 오디오 버퍼의 부분 구간을 정의합니다. `'UnitIsSeconds'`는 지정한 루프 경계가 오디오 샘플 프레임 단위인지 실시간 초 단위인지 알려 줍니다. 자세한 설명은 `'SetLoop'` 함수의 도움말을 참고하십시오.
- `'specialFlags'`: 슬롯 처리를 변경하는 특수 모드 플래그를 전달하기 위한 선택적 매개변수입니다. 기본값은 `0`입니다. 값 `'1'`을 사용하거나 더하면 슬롯이 사용 완료된 뒤 자동으로 비활성화되지 않고 스케줄이 반복 실행될 때 재사용됩니다. 수동 리셋 명령 없이 스케줄을 자동 반복하려면 스케줄의 모든 슬롯에 이 플래그를 설정해야 합니다.

이 함수는 스케줄 안에 특수 명령 슬롯(command slot)을 끼워 넣는 데에도 사용할 수 있습니다. `'bufferHandle'` 인자에 음수를 지정하면 일반 재생 슬롯 대신 명령 슬롯이 정의되며, 해당 숫자가 수행할 동작을 정의하는 명령 코드(command code)가 됩니다. 타이밍 관련 동작의 경우 `'repetitions'` 매개변수가 초 단위의 `'tWhen'` 시각 지정 용도로 활용됩니다.

현재 정의된 명령 코드는 다음과 같습니다(숫자를 더해 옵션을 조합할 수 있습니다):

- `1`: 오디오 재생(및 캡처)을 즉시 일시 정지하고 지정된 `'tWhen'` 목표 시각에 재개합니다.
- `2`: 지정된 `'tWhen'` 목표 시각으로 재생 종료를 (재)예약합니다.

명령 코드로 `1` 또는 `2`를 지정하는 경우 `'tWhen'`의 유형을 반드시 함께 지정해야 합니다:

- `+4`: `'tWhen'`은 `GetSecs()` 스타일의 절대 시스템 시각입니다.
- `+8`: `'tWhen'`은 마지막으로 요청된 재생 시작 시각에 대한 시간 차(time delta)입니다.
- `+16`: `'tWhen'`은 마지막 실제 재생 시작 시각에 대한 시간 차(time delta)입니다.
- `+32`: `'tWhen'`은 마지막으로 요청된 재생 종료 시각에 대한 시간 차입니다. 결함이 있어 동작하지 않습니다(Broken & Defective!!).
- `+64`: `'tWhen'`은 마지막 실제 재생 종료 시각에 대한 시간 차입니다. 결함이 있어 동작하지 않습니다(Broken & Defective!!).

예를 들어 특정 시각에 재생을 (재)시작하려면 명령 코드가 `1 + 4 == 5`이므로 부호를 반전한 `-5`를 `'bufferHandle'`로 설정합니다. 그리고 요청하는 시각을 `'repetitions'` 매개변수에 초 단위의 절대 시각으로 지정합니다.

### 관련 항목 (See also)

[FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [UseSchedule](PsychPortAudio-UseSchedule.md)
