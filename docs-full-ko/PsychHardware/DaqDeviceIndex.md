# DaqDeviceIndex — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqDeviceIndex
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqDeviceIndex — 연결된 USB DAQ 장치 인덱스 목록 조회](../../docs/PsychHardware/DaqDeviceIndex.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
daq = DaqDeviceIndex([DeviceName][, ShowInterfaceNumberWarning=1])
```

연결된 모든 USB-1024LS, USB-1208FS, USB-1408FS 또는 USB-1608FS DAQ 장치의 목록을 반환합니다.

**주의(CAUTION)**: 이 루틴은 GNU/Linux와 MS-Windows에서는 잘 동작하지만, Apple OSX에서는 특히 여러 DAQ 장치가 연결되어 있을 때 매우 불안정합니다. 적절한 DAQ 인덱스를 직접 추정하는 편이 나을 수 있습니다.

**기술 노트(TECHNICAL NOTE)**: `PsychHID('Devices')`를 호출하면 각 USB-1208FS/1408FS 장치는 동일한 일련번호를 공유하는 4개의 HID "장치"로 나타납니다. 이는 인터페이스 `0`, `1`, `2`, `3`이며 장치 목록에서는 보통 역순으로 표시됩니다. 거의 모든 명령이 인터페이스 `0`만 사용하므로, 전체 장치를 대표하는 값으로 인터페이스 `0`을 선택합니다. 모든 Daq 루틴은 인터페이스 `0` 장치만 지정자로 전달받는 것을 기대하며, 다른 인터페이스에 접근해야 하는 소수의 루틴은 내부적으로 자동 처리합니다.

**추가 사항(ADDENDUM)**: 위 설명은 1208FS와 1408FS에는 맞지만 1608FS에는 해당하지 않습니다. Leopard 환경에서 `PsychHID`가 1608FS에 대해 찾는 장치 개수는 뚜렷한 이유 없이 5개에서 7개 사이로 달라집니다. 올바른 인터페이스 개수는 7개인 것으로 보입니다. 1208FS와 마찬가지로 대부분의 통신은 인터페이스 `0`을 통해 이루어지지만, 데이터를 수집할 때(예: `DaqAInScan` 사용 시) 출력은 인터페이스 `1`~`6`을 통해 이루어집니다. `PsychHID`의 인터페이스 열거가 불안정하므로 장치 열거가 올바르게 완료될 때까지 (연속 호출 사이에 `DaqReset`과 아마도 `clear PsychHID`를 호출하면서) 이 함수를 두 번 이상 실행해야 할 수 있습니다. `DaqTest`에서는 1608을 테스트하려 할 때 이 함수가 올바른 인터페이스 수를 반환하지 않으면 사용자에게 경고가 표시되므로, 여기서 발생하는 경고를 억제하기 위한 플래그로 두 번째 선택적 인자를 추가했습니다. — mpr

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqFind`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqDeviceIndex.m`
