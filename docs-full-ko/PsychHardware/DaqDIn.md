# DaqDIn — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDIn
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDIn — 디지털 I/O 포트 상태 읽기](../../docs/PsychHardware/DaqDIn.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
data = DaqDIn([DeviceIndex], [NumberOfPorts])
```

**USB-1208FS**: 디지털 포트를 읽습니다. 이 명령은 DIO 포트의 현재 상태를 읽으며, 반환 값은 포트 핀에서 관찰되는 값입니다.

- `data(1)`: 포트 A에서 읽은 8비트 값입니다.
- `data(2)`: 포트 B에서 읽은 8비트 값입니다.
- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.

**USB-1608FS**: 포트가 하나뿐이므로 의미 있는 반환 값도 하나뿐입니다. DAQ 장치가 하나뿐이라면 첫 번째 인자는 생략할 수 있지만, `DeviceIndex`를 명시하면 코드가 더 빠르게 실행됩니다. 두 번째 인자도 선택 사항이며, 생략하면 소프트웨어가 장치 유형에 따라 `1`인지 `2`인지 판별을 시도합니다. 이를 명시적으로 지정하면 2.67 GHz 프로세서를 장착한 듀얼 코어 Mac에서 호출당 약 1~2 ms 속도가 빨라집니다. — mpr

**USB-1024LS**: 세 개의 포트가 있으며 번호는 `1` = 포트 A, `4` = 포트 B, `10` = 포트 C(`8` = portC low와 `2` = portC high의 합)입니다. 포트 C를 하위(low)와 상위(high) 부분으로 나누어 두 번 호출해 읽어야 할 수도 있습니다. 이 카드는 상위·하위 포트 C를 따로 다루지 않고 포트 C 전체를 한 번에 입력으로 사용할 때 잘 동작함이 검증되었습니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 12/18/07 mpr: 두 번째 인자를 추가하고 첫 번째 인자를 선택적으로 변경.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.
- 5/22/08 mk: USB-1024LS 장치 지원 추가(미테스트!).
- 5/23/08 mk: HID 장치 목록 캐싱 추가.
- 07/31/16 mk: 1024LS에 대한 실험적 기능 메모 제거(테스트 완료 및 정상 동작 확인).

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDIn.m`
