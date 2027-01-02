# PsychHID('KbQueueCreate') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueCreate
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('KbQueueCreate') — 입력 이벤트 큐 생성](../../docs/PsychHardware/PsychHID-KbQueueCreate.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
PsychHID('KbQueueCreate', [deviceNumber][, keyFlags=all][, numValuators=0][, numSlots=10000][, flags=0][, windowHandle=0])
```

입력 장치(키보드, 키패드, 마우스 등)가 생성하는 이벤트를 위한 큐를 생성합니다.

기본적으로는 운영체제별 휴리스틱(heuristic)에 따라 정해진 기본 키보드 장치를 사용합니다. 키보드를 찾지 못하면 첫 번째 키패드 장치를 사용하고, 그다음으로 마우스 등의 다른 장치를 사용합니다. 선택적으로 임의의 키보드나 HID 장치의 `deviceNumber`를 지정할 수 있습니다.

MS-Windows에서는 서로 다른 키보드와 마우스를 개별적으로 열거할 수 없습니다. 따라서 키보드와 마우스에서는 `deviceNumber` 인자가 대부분 쓸모가 없으며, 보통 시스템 키보드나 마우스만 확인할 수 있습니다.

선택적 인자인 `keyFlags`는 기록할 키/버튼 코드를 지정하는 벡터입니다. 이 인자를 제공하면 지정된 키나 버튼만 기록하고 나머지는 무시합니다. 기본값에서는 사용 가능한 모든 키와 버튼을 기록합니다.

`numValuators` 인자는 축(axis)이나 버튼 외의 다른 입력을 가진 입력 장치에만 적용됩니다. 0이 아닌 값으로 설정하면 선택한 입력 장치로부터 최대 `numValuators`개의 추가 값을 기록합니다. 마우스에서는 처음 두 채널이 마우스 `(x, y)` 위치를 기록할 수 있고, 조이스틱에서는 `(x, y)` 기울기나 다른 슬라이더·레버·노브의 변화를 기록할 수 있으며, 터치스크린에서는 `(x, y)` 터치 위치, 터치 압력 또는 기타 터치 속성을 보고할 수 있습니다. 이러한 속성의 지원 여부는 운영체제에 따라 다르므로, 일부 시스템에서는 `numValuators > 0`으로 설정하더라도 추가 정보를 받지 못할 수 있습니다.

`numSlots` 인자는 이벤트 버퍼의 최대 용량을 정의합니다. 사용자 스크립트가 이벤트를 꺼내 가지 않은 상태에서 `numSlots`개의 이벤트가 큐에 쌓이면 이벤트 기록이 중단되고 버퍼 가득 참 경고가 출력됩니다. 생략 시 기본값은 `10000`개 이벤트입니다. 단순한 키/버튼 누름·뗌 이벤트 수집에는 충분하지만, 마우스 이동, 조이스틱 이동, 터치스크린 입력처럼 초당 수백 개의 이벤트를 생성할 수 있는 연속 입력을 장시간 시행(trial) 동안 수집할 때는 부족할 수 있습니다.

`flags`는 큐의 동작을 변경하는 선택적 플래그입니다. 기본값은 `0`(기본 동작)입니다.
- `+1`: 합성 키 반복(synthetic key repeat) 이벤트를 항상 무효로 표시하여 억제합니다. Linux에서만 지원됩니다.
- `+2`: 합성 키 반복 이벤트를 무효로 표시하지 않고 항상 허용합니다. Linux에서만 지원됩니다.
- `+4`: 포인터 가속(pointer acceleration) 등의 처리를 피하고 원시 valuator 상태(raw valuator state)를 가져오려 시도합니다. Linux와 Windows에서만 지원됩니다. 마우스와 터치패드 장치에서는 보통 절대 위치 값 대신 상대 이동량, 즉 이동 델타(movement delta)를 보고합니다.

`windowHandle`은 연결된 온스크린 창(onscreen window)에 대한 윈도잉 시스템별 선택적 핸들입니다.

### 참고 항목

`KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueFlush`, `KbQueueRelease`
