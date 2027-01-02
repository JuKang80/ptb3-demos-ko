# DaqGetAll — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqGetAll
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqGetAll — 모든 아날로그·디지털 입력 일괄 읽기](../../docs/PsychHardware/DaqGetAll.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
data = DaqGetAll(DeviceIndex)
```

USB-1208FS: 모든 아날로그 및 디지털 입력 값을 조회합니다. 이 명령은 모든 아날로그 입력 채널과 디지털 I/O에서 값을 읽습니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `data.analog`: 아날로그 입력 채널들에서 읽은 값의 `1x16` 배열입니다.
- `data.digital(1)`: 디지털 포트 A에서 읽은 값(`0`~`255`)입니다.
- `data.digital(2)`: 디지털 포트 B에서 읽은 값(`0`~`255`)입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqGetAll.m`
