# GetGamepadIndices — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetGamepadIndices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetGamepadIndices — 연결된 게임패드 장치 인덱스 조회](../../docs/PsychHardware/GetGamepadIndices.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
[gamepadIndices, productNames, allInfos] = GetGamepadIndices([productName][, serialNumber][, locationID])
```

`PsychHID`는 컴퓨터에 연결된 각 USB HID 장치에 고유한 인덱스를 부여합니다. `GetGamepadIndices`는 이러한 HID 장치 가운데 게임패드(gamepad)에 해당하는 장치들의 인덱스를 반환합니다. 각 게임패드의 제품 이름은 두 번째 반환 인수로 제공되며, 특정 인덱스와 연결된 게임패드를 식별하는 데 유용합니다. 세 번째 반환 인수는 게임패드 장치에 대한 전체 정보가 담긴 셀 배열(cell-array)입니다. 예를 들어 `allInfos{1}`은 첫 번째로 감지된 게임패드에 대해 알려진 모든 정보를 반환합니다.

여러 대의 게임패드가 연결되어 있는 경우, 다음 선택적 일치 기준을 지정하여 반환되는 게임패드 집합을 제한할 수 있습니다.

- `product`: 대상 장치의 제품 이름(`'productNames'`에 반환되는 값과 동일).
- `serialNumber`: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열입니다.
- `locationID`: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID. 이 번호는 특정 연결 포트마다 고유하도록 설계되어 있습니다. 예를 들어 장치를 컴퓨터의 동일한 USB 포트에 연결할 때마다 같은 번호가 반환됩니다. 이 값은 컴퓨터를 재부팅해도 유지되지만, 운영체제 업그레이드 후에는 유지되지 않을 수 있으며 OS 버그로 인해 전혀 유지되지 않을 수도 있으므로 환경에 따라 다를 수 있습니다. Linux X11에서는 현재 구현상 `locationID`가 의미가 없으므로 `interfaceID`로 재매핑되어 있습니다.

### LINUX

Linux에서 필요한 설정 방법은 `"help Gamepad"`의 Linux 전용 도움말 섹션을 참고합니다.

### WINDOWS

`GetGamepadIndices`는 Windows에서 동작하지 않습니다.

### 참고 항목

`GetKeyboardIndices`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetGamepadIndices.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/GetGamepadIndices.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/GetGamepadIndices.m))
