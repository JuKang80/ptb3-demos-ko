# DaqSetCal — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqSetCal
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqSetCal — 보정 단자(CAL) 기준 전압 출력 설정](../../docs/PsychHardware/DaqSetCal.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqSetCal(DeviceIndex, on)
```

USB-1208FS의 CAL 출력을 설정합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `on`: `1` = 켜기(`+2.5 V`), `0` = 끄기(`0 V`).

### USB-1608FS

인자와 로직은 동일하지만, `on`이 더 다양한 값을 받아 여러 수준의 출력을 생성할 수 있습니다:

| `on` | 출력 전압 (Volts) |
|---|---|
| `0` | `0` |
| `1` | `0.625` |
| `2` | `1.25` |
| `3` | `2.5` |
| `4` | `5` |

USB-1608FS의 보정 단자(calibration terminal)는 17번 핀입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqCalibrateAIn`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqSetCal.m`
