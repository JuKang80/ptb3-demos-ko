# DaqAOut — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAOut
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAOut — 아날로그 출력 채널 단발 전압 출력](../../docs/PsychHardware/DaqAOut.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqAOut(DeviceIndex, channel, v)
```

USB-1208FS 아날로그 출력 함수입니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `channel`: `0` 또는 `1`입니다.
- `v`: `0`에서 `1` 사이의 값으로, `0`에서 `4.095 V` 범위의 출력 전압을 생성합니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAInScan`, `DaqAOutScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAOut.m`
