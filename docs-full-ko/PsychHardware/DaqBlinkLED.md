# DaqBlinkLED — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqBlinkLED
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqBlinkLED — DAQ 장치 상태 LED 점멸](../../docs/PsychHardware/DaqBlinkLED.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqBlinkLED(DeviceIndex)
```

USB-1208FS의 LED를 깜빡이게 합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 11/13/07 mpr: Leopard가 설치된 Mac Pro에서 MATLAB 2007b로 USB-1608FS에서 테스트. 수정 없이 동작함!
- 1/10/08 mpr: 내부 일관성 개선 작업(`"device"`를 `"daq"`로 변경, `"DaqTest"` 및 `"PsychHIDTest"` 수정).
- 5/22/08 mk: USB-1024LS 장치 지원 추가(미테스트!).
- 5/23/08 mk: HID 장치 목록 캐싱 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqBlinkLED.m`
