# DaqDOut — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDOut
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDOut — 디지털 I/O 포트 8비트 값 출력](../../docs/PsychHardware/DaqDOut.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqDOut(DeviceIndex, port, data)
```

**USB-1208FS**: 디지털 포트에 값을 씁니다. 이 명령은 출력으로 구성된 DIO 포트 비트에 데이터를 기록합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `port`: `0` = 포트 A, `1` = 포트 B
- `data`: `0`~`255` 범위의 8비트 값입니다.

**USB-1608FS**: DIO 포트가 하나뿐이므로 두 번째 인자는 무관하며 전달하더라도 무시됩니다. 함수가 장치가 1608인지 확인해 그에 맞게 동작합니다.

**USB-1024LS**: 세 개의 포트가 있으며 번호는 `1` = 포트 A, `4` = 포트 B, `10` = 포트 C(`8` = portC low와 `2` = portC high의 합)입니다. 포트 C를 하위(low)와 상위(high) 부분으로 나누어 두 번 호출해 설정해야 할 수도 있습니다. 이 카드는 포트 A 또는 B를 출력으로 사용할 때 잘 동작함이 검증되었습니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 12/18/07 mpr: USB-1608FS 사용을 위해 업데이트.
- 1/11/08 mpr: Daq 함수 전반의 일관성 개선 작업.
- 5/22/08 mk: USB-1024LS 장치 지원 추가(미테스트!).
- 5/23/08 mk: HID 장치 목록 캐싱 추가.
- 07/31/16 mk: 1024LS에 대한 실험적 기능 메모 제거(테스트 완료 및 정상 동작 확인).

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDOut.m`
