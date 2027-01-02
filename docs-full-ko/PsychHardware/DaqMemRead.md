# DaqMemRead — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqMemRead
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqMemRead — DAQ 설정 메모리(EEPROM) 읽기](../../docs/PsychHardware/DaqMemRead.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
[data, [errorstructure]] = DaqMemRead(DeviceIndex, address, bytes)
```

USB-1208FS: 메모리를 읽습니다. 이 명령은 구성 메모리(EEPROM)에서 데이터를 읽어 옵니다. 메모리의 모든 영역을 읽을 수 있습니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `address`: 읽기를 시작할 16비트 시작 주소입니다.
- `bytes`: 읽을 바이트 수로, 최대 62바이트입니다.

이 함수가 호출하는 여러 함수에서 오류가 발생할 수 있으므로 `errorstructure`는 벡터입니다. 두 개의 출력 인자로 호출했을 때만 반환됩니다.

관련 항목: `DaqWriteCode`, `DaqMemWrite`, `Daq`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqMemRead.m`
