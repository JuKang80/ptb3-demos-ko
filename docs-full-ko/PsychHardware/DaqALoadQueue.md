# DaqALoadQueue — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqALoadQueue
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqALoadQueue — 아날로그 입력 채널 및 이득 큐 로드](../../docs/PsychHardware/DaqALoadQueue.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqALoadQueue(DeviceIndex, channel, range)
```

### USB-1208FS

채널/이득 큐(channel/gain queue)를 로드합니다. USB-1208FS는 아날로그 입력 채널을 임의의 순서로, 각각 임의의 이득 설정으로 스캔할 수 있습니다. `DaqALoadQueue`를 사용하면 그 순서를 지정할 수 있습니다.

- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `channel`: 길이가 `1`~`8`인 벡터입니다. 각 값(`0`~`15`)은 다양한 단극(single-ended) 또는 차동(differential) 측정을 선택합니다.

| `channel` | 측정 방식 (Measurement) |
|---|---|
| `0` | `0-1` (differential) |
| `1` | `2-3` (differential) |
| `2` | `4-5` (differential) |
| `3` | `6-7` (differential) |
| `4` | `1-0` (differential) |
| `5` | `3-2` (differential) |
| `6` | `5-4` (differential) |
| `7` | `7-6` (differential) |
| `8` | `0` (single-ended) |
| `9` | `1` (single-ended) |
| `10` | `2` (single-ended) |
| `11` | `3` (single-ended) |
| `12` | `4` (single-ended) |
| `13` | `5` (single-ended) |
| `14` | `6` (single-ended) |
| `15` | `7` (single-ended) |

- `range`: `channel`과 같은 길이의 벡터로, 값 `0`~`7`을 사용해 대응하는 채널의 원하는 이득(및 전압 범위)을 지정합니다. 단, `7`보다 큰 채널의 경우는 예외입니다. 단극 입력은 항상 범위가 `±10 V`이므로, 단극 측정에 대해 `0` 이외의 범위를 설정하려 해도 그 설정은 무시됩니다. 차동 측정(채널 `0:7`)에서 이 함수에 전달하는 값과 이득(및 실제 범위) 간의 매핑은 다음과 같습니다:
  - `0`: 1x (`±20 V`)
  - `1`: 2x (`±10 V`)
  - `2`: 4x (`±5 V`)
  - `3`: 5x (`±4 V`)
  - `4`: 8x (`±2.5 V`)
  - `5`: 10x (`±2 V`)
  - `6`: 16x (`±1.25 V`)
  - `7`: 20x (`±1 V`)

### USB-1608FS

- `DeviceIndex`: USB-1208FS와 동일한 의미입니다.
- `channel`: 약간 다릅니다. 1608FS에서는 단극 입력만 정의되어 있으므로 채널 범위는 `0`부터 `7`까지뿐입니다. 또한 이득 큐를 로드할 때는 8개 채널 모두에 대해 로드하도록 되어 있으며, `AInScan`은 어떤 채널을 확인할지 결정하는 수단으로 이득 큐를 사용하는 것을 허용하지 않습니다. 즉, 1208(및 아마 1408) 장치처럼 1608 장치에서 임의 순서의 채널을 스캔할 수는 *없습니다*. 또한 장치의 현재 이득 큐 상태를 폴링해 읽어 오는 방법도 없는 것으로 보입니다.
  이 모든 제약 때문에 설계 선택이 필요했습니다. 두 유형의 장치에서 이 함수의 사용법을 가능한 한 비슷하게 유지하기 위해, 사용자는 여전히 (중복이 없는 한) 임의의 채널/이득 쌍을 전달할 수 있으며 함수는 다른 채널의 이득을 건드리지 않으려 최대한 노력합니다. 안전하게 쓰려면 항상 8개 채널 모두의 이득을 지정해야 하지만, 실제로는 이득을 명시적으로 설정한 채널에서만 값을 읽게 될 것입니다(비록 1208FS처럼 이 함수 호출만으로 그 동작이 자동으로 일어나지는 않더라도 말입니다).
  하지만 장치에서 현재 이득 큐 설정을 읽어 올 수 없으므로 환경설정(Preferences) 파일을 사용합니다. 대체로 잘 동작하겠지만, 여러 계정이 장치를 함께 사용하거나 장치를 가끔 다른 컴퓨터에 연결하는 경우에는 사용자가 지정하지 않은 일부 이득 값이 바뀔 수 있습니다. 다시 강조하지만, 항상 8개 채널 모두의 이득을 지정하는 것이 좋습니다!
- `range`: 1608에서도 1208과 개념적 의미는 같지만 수치가 다릅니다:

```text
0 for 1x (+/- 10 V),      1 for 2x (+/- 5 V),
2 for 4x (+/- 2.5 V),     3 for 5x (+/- 2 V),
4 for 8x (+/- 1.25 V),    5 for 10x (+/- 1 V),
6 for 16x (+/- 0.625 V),  7 for 32x (+/- 0.3125 V).
```

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqAIn`, `DaqAInScan`, `DaqAInScanBegin`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 1/8/08 mpr: 1608에 적합한 동작 추가.
- 6/23/15 mk: Octave 호환성 확보 및 1608-FS 환경설정 파일 캐싱 수정.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqALoadQueue.m`
