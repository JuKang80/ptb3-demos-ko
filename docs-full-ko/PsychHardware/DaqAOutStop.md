# DaqAOutStop — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAOutStop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAOutStop — 아날로그 출력 스캔 중지](../../docs/PsychHardware/DaqAOutStop.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqAOutStop(DeviceIndex)
```

USB-1208FS의 아날로그 출력 스캔을 중지합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqAOutScan`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAOutStop.m`
