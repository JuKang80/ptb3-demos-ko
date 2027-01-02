# DaqGetStatus — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqGetStatus
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqGetStatus — DAQ 장치 동기화·트리거·프로그램 모드 상태 조회](../../docs/PsychHardware/DaqGetStatus.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
status = DaqGetStatus(DeviceIndex)
```

USB-1208FS: 장치 상태를 조회합니다.

- `status.master`: `0` = 동기 슬레이브(sync slave), `1` = 동기 마스터(sync master).
- `status.rising`: `0` = 하강 에지(falling edge) 트리거, `1` = 상승 에지(rising edge) 트리거.
- `status.program`: `1` = 프로그램 메모리 업데이트 모드.
- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqGetStatus.m`
