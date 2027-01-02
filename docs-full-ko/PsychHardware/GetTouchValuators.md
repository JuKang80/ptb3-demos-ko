# GetTouchValuators — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetTouchValuators
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetTouchValuators — 터치 이벤트의 원시 valuator 값 의미 해석](../../docs/PsychHardware/GetTouchValuators.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
event = GetTouchValuators(event, deviceInfo)
```

입력으로 전달된 `event`를 보강한 버전인 `event`를 반환합니다. 즉, `deviceInfo`에 담긴 장치별 의미 매핑(semantic mapping) 정보를 사용하여 지정한 터치 입력 이벤트에 추가적인 의미 정보를 확장해 넣습니다.

### 일반적인 사용법 (Typical use)

1. 스크립트 시작 시 `deviceInfo`를 가져옵니다.

```matlab
deviceInfo = GetTouchDeviceInfo(deviceIndex);
```

2. 가져온 각 터치 이벤트 `evt = TouchEventGet(...)`에 대해 다음과 같이 호출합니다.

```matlab
evt = GetTouchValuators(evt, deviceInfo)
```

특정 운영체제/디스플레이 시스템과 장치 조합에서 어떤 정보를 사용할 수 있는지는 달라질 수 있지만, 반환되는 `event` 구조체에는 다음과 같은 추가 필드가 포함될 수 있습니다.

- `.RawX` = 터치의 원시(raw) 장치 x 위치입니다.
- `.RawY` = 터치의 원시(raw) 장치 y 위치입니다.
- `.ToolX` = 감지 가능한 경우, 접근 중인 도구(tool)의 원시 장치 x 위치입니다.
- `.ToolY` = 감지 가능한 경우, 접근 중인 도구(tool)의 원시 장치 y 위치입니다.
- `.ToolType` = 표면에 사용된 도구의 종류입니다. 손가락(finger), 손바닥(palm), 그리고 여러 종류의 스타일러스(stylus)를 나타내는 숫자가 저장됩니다.
- `.Pressure` = 터치가 터치 장치 표면에 가하는 압력으로, `0.0`~`1.0` 범위로 정규화되어 있습니다.
- `.Distance` = 터치 표면으로부터의 거리로, `0.0`~`1.0` 범위로 정규화되어 있습니다. `0.0`은 접촉(contact) 상태를, `1.0`은 여전히 감지 가능한 최대 거리(즉, 표면 위에 떠 있는 hover 상태)를 뜻합니다.
- `.TouchMajor` = 터치 영역의 모양을 근사하는 타원의 장축(major axis) 길이로, 장치 단위(device units)로 표시됩니다.
- `.TouchMinor` = 터치 영역의 모양을 근사하는 타원의 단축(minor axis) 길이로, 장치 단위(device units)로 표시됩니다.
- `.WidthMajor` 및 `.WidthMinor` = 화면에 접근하는 전체 물체를 근사하는 타원의 장축/단축 너비입니다. `.Pressure`나 `.Distance` 정보가 없을 때 `TouchMajor / WidthMajor` 및 `TouchMinor / WidthMinor` 비율을 사용해 터치가 얼마나 가깝거나 강한지 근사할 수 있습니다.
- `.Orientation` = 터치 접촉 영역이 원형이 아니고 하드웨어가 터치 영역의 방향을 감지할 수 있는 경우, 방향을 도(degree) 단위로 저장합니다. `0`도는 위쪽 방향(터치 표면의 양의 y축과 정렬된 방향)을 뜻합니다. `0`도보다 크면 시계 방향 회전, `0`도보다 작으면 반시계 방향 회전입니다. 많은 장치에서는 방향을 전혀 감지하지 못하거나, 접촉이 수직 방향(`0`도)에 가까운지 수평 방향(`90`도)에 가까운지만 구분할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetTouchValuators.m`
