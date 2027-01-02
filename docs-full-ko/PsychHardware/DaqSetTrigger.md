# DaqSetTrigger — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqSetTrigger
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqSetTrigger — 외부 트리거 에지(상승·하강) 방향 설정](../../docs/PsychHardware/DaqSetTrigger.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqSetTrigger(DeviceIndex, rising)
```

USB-1208FS: 외부 트리거를 구성합니다. 이 함수는 아날로그 입력용 외부 트리거를 설정합니다. 트리거는 논리 상승 에지(`rising = 1`) 또는 하강 에지 입력(`rising = 0`)에 반응하도록 구성할 수 있습니다. 트리거가 수신되면 설정된 대로 아날로그 입력이 진행됩니다. 이 기능을 사용하려면 `DaqAInScan` 명령에서 `options.trigger`가 `1`이어야 합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `rising`: 외부 트리거에 대해 원하는 에지 유형(`0` = 하강, `1` = 상승)을 선택합니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqSetTrigger.m`
