# DaqSetSync — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqSetSync
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqSetSync — 다중 DAQ 동기화(SYNC) 마스터·슬레이브 설정](../../docs/PsychHardware/DaqSetSync.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqSetSync(DeviceIndex, type)
```

USB-1208FS: 동기화(sync) 입출력을 구성합니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `type`: `0` = 마스터(master), `1` = 연속 클록을 사용하는 슬레이브(slave with continuous clock), `2` = 게이트 클록을 사용하는 슬레이브(slave with gated clock).

이 명령은 동기화 신호(sync signal)를 구성합니다. 동기화 신호는 여러 장치의 아날로그 입력 스캔을 동기화하는 데 사용할 수 있습니다. 여러 장치를 함께 사용할 때는 한 장치를 마스터로 선택하고 나머지를 슬레이브로 설정합니다. 모든 장치의 sync 신호 단자를 서로 배선해 연결해야 합니다. 마스터는 매 샘플마다 펄스를 출력하고, 모든 장치가 동시에 샘플을 수집합니다. 또한 외부 TTL/CMOS 클록 신호(최대 속도 50 kHz)로 하나 이상의 장치의 샘플링 속도를 맞추는 데도 사용할 수 있습니다.

외부 트리거와 함께 사용할 수도 있습니다. 외부 트리거 신호를 마스터 장치에 연결하면 마스터가 트리거될 때 모든 장치가 함께 샘플링을 시작합니다. 슬레이브로 구성된 장치는 `AInScan` 명령을 받더라도 sync 입력에서 펄스를 감지하기 전까지는 데이터를 수집하지 않습니다. 연속 클록 슬레이브로 구성한 경우 `AInScan`을 준비(set up)하는 데 추가 sync 펄스가 하나 더 필요합니다. 게이트 클록 슬레이브로 구성한 경우에는 추가 sync 펄스가 필요하지 않지만, 장치가 `AInScan` 설정을 수행하는 동안 sync 펄스가 수신되면 오동작이 발생할 수 있습니다. 이 모드는 마스터 장치에 `AInScan` 명령이 내려지기 전까지는 sync 신호가 존재하지 않는 다른 USB-1208FS와 동기화할 때 사용하도록 설계되었습니다. 장치는 이 명령을 수신하면 `SYNC` 핀을 적절한 입력/출력 상태로 전환합니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqSetSync.m`
