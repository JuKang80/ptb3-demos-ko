# DaqAOutScan — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAOutScan
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAOutScan — 클록 동기화 아날로그 출력 파형 스캔](../../docs/PsychHardware/DaqAOutScan.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
params = DaqAOutScan(DeviceIndex, v, options)
```

USB-1208FS 아날로그 출력 스캔입니다. 1개 또는 2개 채널로 샘플링된 아날로그 출력 전압 파형을 생성합니다. 이 명령은 `"v"`에 담긴 값(채널당 1열)을 지정된 범위의 (1개 또는 2개) 출력 채널로 전송합니다.

- `params.fActual`: 실제 샘플링 주파수(`sample/channel/s`)입니다. 요청한 샘플링 주파수 `options.f`에 가능한 한 가장 가까운 값입니다.
- `params.countActual`: 실제로 전송된 채널당 총 샘플 수입니다.
- `params.start`: 첫 번째 리포트(`"v"` 데이터)가 장치로 전송된 시각입니다.
- `params.end`: 마지막 리포트가 장치로 전송된 시각입니다.
- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `v`: 채널당 1열로 이루어진 행렬입니다(단일 채널만 사용하는 경우 벡터를 열 벡터나 행 벡터 어느 쪽으로 전달해도 됩니다). 각 값은 `0`에서 `1` 사이의 `double`이며, `0`에서 `4.095 V` 범위의 출력 전압을 생성합니다.
- `options.FirstChannel`: 스캔의 첫 번째 채널(`0`~`1`)입니다. (이전 명칭 `"options.lowChannel"`은 더 이상 사용되지 않습니다.)
- `options.LastChannel`: 스캔의 마지막 채널(`0`~`1`)이며 `options.FirstChannel` 이상이어야 합니다. `options.FirstChannel`과 `options.LastChannel` 값이 스캔할 채널 범위를 지정합니다. (이전 명칭 `"options.highChannel"`은 더 이상 사용되지 않습니다.)
- `options.f`: 원하는 샘플링 주파수(`sample/channel/s`)로, 범위는 `0.596/c` ~ `10e6/c` Hz입니다(여기서 `c`는 스캔할 채널 수).
- `options.trigger`: `1` = 외부 트리거 사용. 외부 트리거를 사용해 스캔을 동기적으로 시작할 수 있습니다. 이 비트가 설정되면 장치는 적절한 트리거 에지가 감지될 때까지 기다린 뒤 지정된 속도로 샘플 출력을 시작합니다.
- `options.getReports`: `1`(기본값) = `"v"`의 각 데이터 블록을 보내기 전에 USB-1208FS로부터 리포트를 수신할 때까지 대기합니다. `0` = 적절한 속도로 추정되는 간격에 맞춰 데이터 블록을 전송합니다.
- `options.print`: `1` = 진단 출력 활성화, `0`(기본값) = 진단 출력 안 함.

**제한 사항(LIMITATIONS)**: 2005년 4월 17일 기준으로 `DaqAOutScan`은 1개 채널에서는 최대 `2000 sample/s`, 2개 채널에서는 최대 `200 sample/channel/s`까지 정상 동작합니다(두 한계가 정확히 2배 차이가 아닌 점은 의외입니다). 이보다 빠르게 시도하면 여러 문제가 발생합니다. 때로는 `"data underrun"` 오류가 나고, 때로는 `PsychHID`의 `SetReport` 호출이 영원히 멈춰 반환되지 않아 MATLAB을 종료해야 합니다. 이런 현상이 왜 발생하는지는 파악하지 못했으며 원래 일어나서는 안 되는 문제입니다. 이 문제를 이해하고 해결하기 위해 Measurement Computing과 Apple에 도움을 요청하고 있습니다. 다만 현재 달성된 속도만으로도 당장의 필요에는 충분하며, 다른 많은 사용자에게도 그러기를 바랍니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAOutScan.m`
