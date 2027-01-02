# DaqDReadBit — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDReadBit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDReadBit — USB-1608FS 디지털 포트 단일 비트 읽기](../../docs/PsychHardware/DaqDReadBit.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
BitValue = DaqDReadBit(DeviceIndex, BitNumber)
```

USB-1608FS: 디지털 포트에 쓰기를 수행합니다. 이 명령은 출력으로 구성된 DIO 포트 비트에 데이터를 씁니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1608FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `BitNumber`: 읽을 비트를 지정하는 `0`~`8` 범위의 정수입니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

> **주의**: 사용 중인 DAQ가 USB-1208FS 또는 USB-1408FS인 경우, 이 코드는 테스트되지 않았으며 해당 장치에서 실행되지 않을 가능성이 높습니다. USB-1608FS에는 DIO 포트가 하나뿐이며 이 코드는 이를 전제로 작성되었습니다. 12비트 또는 14비트 장치에서 동작하게 하려면 추가 입력(포트 번호)을 받도록 수정하면서 16비트 장치에서는 기존대로 동작하도록 유지해야 합니다. 그 방법에 대한 예시는 `DaqDConfigPort`에서 찾을 수 있습니다. — mpr

1208FS나 1408FS에서 이 코드가 동작하게 하려면 `SetReport` 호출을 수정해 `BitNumber` 앞에 포트 번호(`0` 또는 `1`)를 추가해야 할 것으로 보입니다. 그것만으로 충분하기를 바라지만, 테스트할 해당 장치가 없어 이 수정은 구현하지 않았습니다. DAQ에 DIO 포트가 2개인지 확인하고 추가된 포트를 처리하도록 입력과 리포트를 구성하는 방법은 `DaqDOut`의 코드를 참고하십시오.

한 번에 여러 비트를 읽을 수 있도록 `BitNumber`에는 벡터를 전달할 수 있습니다.

### 변경 이력

- 12/xx/07 mpr: `DaqDIn`에서 코드를 가져와 이 함수로 변환.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDReadBit.m`
