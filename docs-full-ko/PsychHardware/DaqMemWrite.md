# DaqMemWrite — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqMemWrite
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqMemWrite — DAQ 비휘발성 설정 메모리(EEPROM) 쓰기](../../docs/PsychHardware/DaqMemWrite.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqMemWrite(DeviceIndex, address, data)
```

USB-1208FS: 메모리에 씁니다. 이 명령은 장치의 비휘발성 EEPROM 메모리에 데이터를 기록합니다. 비휘발성 메모리는 보정 계수, 시스템 정보, 사용자 데이터를 저장하는 데 사용됩니다. `0x000`에서 `0x07F`까지의 주소는 펌웨어용으로 예약되어 있어 쓸 수 없습니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `address`: 쓰기를 시작할 16비트 시작 주소입니다.
- `data`: 최대 길이가 59인 벡터로, 원소 하나가 1바이트에 해당합니다.

관련 항목: `DaqWriteCode`, `DaqMemRead`, `Daq`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqMemWrite.m`
