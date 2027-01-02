# DaqDConfigPortBit — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDConfigPortBit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDConfigPortBit — USB-1608FS 디지털 포트 개별 비트 방향 설정](../../docs/PsychHardware/DaqDConfigPortBit.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqDConfigPortBit(DeviceIndex, BitNumber, direction)
```

USB-1608FS: 디지털 포트를 구성합니다. 이 명령은 DIO 포트의 방향을 입력 또는 출력으로 설정합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS(또는 대상 DAQ) 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `BitNumber`: `0:7` 범위이며, 여러 포트를 동시에 구성하려면 벡터를 전달할 수 있습니다.
- `direction`: `0` = 출력(output), `1` = 입력(input); 스칼라이거나 `BitNumber`와 같은 길이의 벡터여야 합니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDReadBit`, `DaqDWriteBit`, `DaqDConfigPort`, `DaqDIn`, `DaqDOut`

> **주의**: 사용 중인 DAQ가 USB-1208FS 또는 USB-1408FS인 경우, 이 코드는 테스트되지 않았으며 해당 장치에서 실행되지 않을 가능성이 높습니다. USB-1608FS에는 DIO 포트가 하나뿐이며 이 코드는 이를 전제로 작성되었습니다. 12비트 또는 14비트 장치에서 동작하게 하려면 추가 입력(포트 번호)을 받도록 수정하면서 16비트 장치에서는 기존대로 동작하도록 유지해야 합니다. 그 방법에 대한 예시는 `DaqDConfigPort`에서 찾을 수 있습니다. — mpr

이 코드는 USB-1208FS 또는 USB-1408FS에서 테스트되지 않았습니다. 해당 장치를 보유하고 있다면 `portnumber`를 추가 입력 매개변수로 받도록 이 코드를 수정해야 합니다. 추가 입력을 처리하는 예시는 `DaqDConfigPort`를 참고하십시오.

### 변경 이력

- 12/17/07 mpr: `DaqDConfigPort` 코드를 가져와 수정.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDConfigPortBit.m`
