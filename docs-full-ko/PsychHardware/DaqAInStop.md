# DaqAInStop — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAInStop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAInStop — 아날로그 입력 스캔 중지](../../docs/PsychHardware/DaqAInStop.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqAInStop(DeviceIndex)
```

USB-1208FS의 아날로그 입력 스캔을 중지합니다. `DaqAInScan`과 `DaqAInScanEnd`가 사용자를 대신해 이미 이 함수를 호출하므로, 직접 명시적으로 호출할 일은 거의 없을 것입니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqAInScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAInStop.m`
