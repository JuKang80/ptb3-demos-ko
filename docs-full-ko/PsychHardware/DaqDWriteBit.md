# DaqDWriteBit — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDWriteBit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDWriteBit — USB-1608FS 디지털 포트 단일 비트 쓰기](../../docs/PsychHardware/DaqDWriteBit.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqDReadBit(DeviceIndex, BitNumber, value)
```

USB-1608FS: 디지털 포트에 비트를 씁니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1608FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

> **주의**: 사용 중인 DAQ가 USB-1208FS 또는 USB-1408FS인 경우, 이 코드는 테스트되지 않았으며 해당 장치에서 실행되지 않을 가능성이 높습니다. USB-1608FS에는 DIO 포트가 하나뿐이며 이 코드는 이를 전제로 작성되었습니다. 12비트 또는 14비트 장치에서 동작하게 하려면 추가 입력(포트 번호)을 받도록 수정하면서 16비트 장치에서는 기존대로 동작하도록 유지해야 합니다. 그 방법에 대한 예시는 `DaqDConfigPort`에서 찾을 수 있습니다. — mpr

- `BitNumber`: 비트를 설정할 채널을 지정하는 `0:7` 범위의 값이어야 합니다. `0`은 나사 단자 21번, `1`은 나사 단자 23번 등에 대응합니다.
- `value`: `0` 또는 `1`이어야 합니다.

한 번에 여러 비트를 쓰기 위해 `BitNumber`에 벡터를 전달할 수 있습니다. 이를 사용하려면 `value`가 `BitNumber`와 같은 길이의 벡터이거나 스칼라여야 하며, 스칼라인 경우 지정된 모든 비트에 해당 값이 설정됩니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDConfigPortBit`, `DaqDReadBit`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`

### 변경 이력

- 12/17/07 mpr: `DaqDOut`에서 코드를 가져와 수정해 작성.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDWriteBit.m`
