# DaqAInScan — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAInScan
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAInScan — 클록 동기화 다채널 아날로그 연속 샘플링](../../docs/PsychHardware/DaqAInScan.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
[data, params] = DaqAInScan(DeviceIndex, options)
```

> **USB-1608FS 사용자 주의**: USB-1608FS는 USB-1208FS와 동작 방식에 상당한 차이가 있으므로 이 도움말 하단 내용을 반드시 확인하십시오. `"channel"`의 의미가 약간 다르며, `options.FirstChannel` 및 `options.LastChannel` 사용에 대한 권장 사항도 USB-1208FS와 정반대입니다. 스캔할 채널을 선택하는 두 가지 방식이 원래 이 함수에서 가장 혼란스러운 부분이었기 때문에 권장 사항을 반대로 바꿀 수밖에 없는 점은 유감스럽습니다. 그러나 USB-1208FS는 이득 큐(gain queue)를 활용해 특정 채널을 선택하도록 지시할 수 있는 반면, USB-1608FS는 그 동작을 허용하지 않습니다. 자세한 내용은 `DaqALoadQueue` 도움말을 참고하십시오. — mpr

### USB-1208FS

아날로그 입력 스캔(클록 동기화 아날로그-디지털 변환)을 수행합니다. 이 명령은 지정된 샘플링 속도로 여러 아날로그 입력 채널을 샘플링하고 측정값을 호스트로 전송합니다. 샘플링이 끝날 때까지 컴퓨터를 점유한 채 한 번의 호출로 전체 작업을 완료하려면 `DaqAInScan`을 사용하십시오. 샘플링 도중에 컴퓨터로 다른 작업을 수행하려면 대신 `DaqAInScanBegin`, `DaqAInScanContinue`, `DaqAInScanEnd`를 사용하십시오.

**`channel`과 `range`를 사용하십시오**: 스캔할 채널은 `"FirstChannel"`과 `"LastChannel"`을 쓰는 방식과 임의의 `"channel"` 목록을 쓰는 두 가지 방식으로 지정할 수 있습니다. 훨씬 일반적이므로 후자를 권장합니다. `"channel"`과 함께 원하는 이득 `"range"` 목록도 대응되게 제공합니다. `FirstChannel`과 `LastChannel`을 사용하면 해당 채널들에 마지막으로 설정되어 있던 기존 이득(`AIn`이나 `ALoadQueue`로 설정된 값)을 그대로 사용해 샘플링합니다. 그러나 `DaqAInScan`은 그 이득 범위가 무엇이었는지 알지 못하므로, 측정값을 전압으로 변환하는 스케일 팩터를 계산할 때 임의로 이득 범위 `3`을 가정합니다. 따라서 어떤 이유로든 `DaqAInScan`을 호출할 때는 `channel`과 `range`를 함께 전달하는 것이 좋습니다.

- `data`: 채널당 1열로 구성된 `NxM` 행렬입니다. 각 측정값은 리포트의 16비트 값을 기반으로 한 `double`형입니다. USB-1208FS에서는 이 16비트 중 상위 12비트만 유효합니다.
- `params.fActual`: 실제 샘플링 주파수(`sample/channel/s`)입니다. 요청한 샘플링 주파수 `options.f`에 가능한 한 가장 가까운 값입니다.
- `params.times`: `data`에 포함된 리포트를 `PsychHID`가 수신한 시각(`GetSecs`)입니다.
- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `options.channel`: 길이가 `1`~`8`인 벡터입니다. 각 값(`0`~`15`)은 8개의 디지타이저를 사용해 다양한 단극(single-ended) 또는 차동(differential) 측정을 선택합니다. 기본값으로 `DaqAInScan`은 `AInScan` 명령을 보내기 전에 `DaqALoadQueue`를 호출해 이 설정을 장치에 전송합니다.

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

- `options.range`: `options.channel`과 같은 길이의 벡터로, 값 `0`~`7`을 사용해 각 대응 채널의 원하는 이득(및 전압 범위)을 지정합니다. 기본값으로 `DaqAInScan`은 `AInScan` 명령을 보내기 전에 `DaqALoadQueue`를 호출해 이를 장치로 전송합니다. `options.range`를 지정하지 않으면, 단극 측정을 수행하는 경우가 아닌 한 결과를 볼트로 변환할 때 적용하는 스케일 팩터 계산에 값 `3`을 가정합니다. 단극 측정에서는 범위가 항상 `±10 V`이므로 `7`보다 큰 채널에 대해 전달한 `range` 값은 무시됩니다.

```text
0 for Gain 1x (+-20 V),     1 for Gain 2x (+-10 V),
2 for Gain 4x (+-5 V),      3 for Gain 5x (+-4 V),
4 for Gain 8x (+-2.5 V),    5 for Gain 10x (+-2 V),
6 for Gain 16x (+-1.25 V),  7 for Gain 20x (+-1 V).
```

- `options.FirstChannel` (`0`~`15`): 스캔의 첫 번째 채널입니다. **권장하지 않음** — 대신 `options.channel`을 사용하십시오. `FirstChannel`과 `LastChannel`을 지정하는 경우 위의 `channel`과 `range`는 지정하지 마십시오. (이전 명칭 `"options.lowChannel"`은 더 이상 사용되지 않습니다.)
- `options.LastChannel` (`0`~`15`): 스캔의 마지막 채널입니다. `FirstChannel`과 `LastChannel` 값은 스캔할 채널 범위를 지정합니다. `FirstChannel`이 `LastChannel`보다 크면 스캔이 순환(wrap)합니다(예: `FirstChannel`이 `14`이고 `LastChannel`이 `1`이면 채널 `14`, `15`, `0`, `1`이 스캔됩니다). **권장하지 않음** — 대신 `options.channel`을 사용하십시오. `FirstChannel`과 `LastChannel`을 지정하는 경우 위의 `channel`과 `range`는 지정하지 마십시오. (이전 명칭 `"options.highChannel"`은 더 이상 사용되지 않습니다.)
- `options.count`: 채널당 원하는 샘플 수로, 32비트 범위(`1`~`4e+09`) 또는 `Inf`입니다. `Inf` 값을 지정하면 무기한으로 실행되는 USB-1208FS의 연속 데이터 수집(continuous data collection) 모드가 호출됩니다.
- `options.ReleaseTime`: `options.continue`(아래 참고)가 `1`이고 `options.count`가 `Inf`일 때만 유효합니다. `options.ReleaseTime`을 미래의 적절한 시각으로 설정한 뒤 `DaqAInScanContinue`를 호출하면 장치의 FIFO에서 데이터를 꺼내 올 수 있습니다. 이 옵션을 적절히 설정하고 `DaqAInScanContinue`를 충분히 자주 호출하면 데이터 손실이 발생하지 않습니다. 그렇지 않으면 FIFO가 가득 차 버려 아무 데이터도 얻지 못합니다.
- `options.f`: 원하는 샘플링 주파수(`sample/channel/s`)로, 범위는 `0.596/c` ~ `10e6/c` Hz입니다(여기서 `c`는 스캔하는 채널 수).
- `options.immediate`: `1` = 즉시 전송 모드(immediate-transfer mode), `0`(기본값) = 블록 전송 모드(block-transfer mode). 낮은 샘플링 속도에서는 즉시 전송 모드가 샘플링된 데이터를 수신하는 지연을 줄여 줍니다. 즉시 전송 모드에서는 버퍼가 가득 찰 때(62바이트)까지 기다리지 않고 각 16비트 샘플을 즉시(2바이트 리포트) 전송합니다. 데이터 손실을 방지하려면 총합 샘플링 속도가 초당 2,000샘플을 초과할 때는 이 모드를 사용하지 말아야 합니다. `options.print`를 활성화하면 즉시 모드에서는 1샘플 리포트(2바이트)를 받고, 블록 전송 모드에서는 덜 빈번하게 31샘플 리포트(62바이트)를 받는 차이를 명확히 볼 수 있습니다.
- `options.trigger`: `1` = 외부 트리거 사용, `0`(기본값). 외부 트리거를 사용해 데이터 수집을 동기적으로 시작할 수 있습니다. 이 비트가 설정되면 장치는 적절한 트리거 에지(trigger edge)가 감지될 때까지 대기한 뒤 지정된 속도로 데이터 샘플링을 시작합니다. 트리거가 감지되기 전까지는 메시지가 전송되지 않습니다.
- `options.retrigger`: `1` = 재트리거 모드(retrigger mode), `0`(기본값) = 일반 트리거. 재트리거 모드 옵션은 트리거를 사용할 때만 적용됩니다. 연속 모드에서 `options.count`개의 샘플을 수집한 뒤 트리거를 다시 대기(rearm) 상태로 만듭니다.
- `options.sendChannelRange`: `1`(기본값)이면 `AInScan` 명령을 보내기 전에 `DaqALoadQueue`를 호출하여(제공된 경우) `options.channel`과 `options.range` 목록을 장치로 전송하도록 요청하며, `0`이면 전송하지 않습니다. 이 목록은 장치에 유지되므로, (`DaqAInScan`을 통하거나 직접 `DaqALoadQueue`를 호출해) 이미 한 번 전송했다면 이후 전송을 생략해 시간을 절약할 수 있습니다. 이 옵션을 `0`으로 설정하더라도 `DaqAInScan`이 USB-1208FS에 보낼 `AInScan` 명령의 개수와 주파수 매개변수를 설정하기 위해 사용 중인 채널 수를 알아야 하므로 `options.channel`과 `options.range` 인자는 여전히 전달해야 합니다. `FirstChannel`과 `LastChannel`을 지정하면 이 옵션의 기본값은 `0`입니다.
- `options.queue`: `1` = 채널 이득 큐(즉 `"channel"` 및 `"range"`) 사용, `0` = `options.FirstChannel` 및 `options.LastChannel` 인자 사용. 직접 설정할 필요가 없으며, 제공한 매개변수에 따라 자동으로 설정됩니다.
- `options.print`: `1` = 리포트 진단 출력 활성화, `0`(기본값) = 진단 출력 안 함.
- `options.begin`: `1`(기본값)이면 새 스캔을 시작합니다.
- `options.continue`: `1`(기본값)이면 (`PsychHID` 내부에서) 리포트를 수신합니다.
- `options.end`: `1`(기본값)이면 완료될 때까지 기다린 뒤 결과를 반환합니다.
- `options.nodiscard`: 선택적 필드입니다. `1`(`true`)이면 리포트 번호가 연속적인지 확인하는 검사를 건너뛰고 어떤 데이터도 버리지 않습니다.

**제한 사항(LIMITATION)**: Measurement Computing의 문서에서는 50 kHz 속도를 언급하지만 이는 이론적 한계입니다. 2005년 4월 17일 기준으로 `DaqAInScan`은 `2000/c` `sample/channel/s`를 달성합니다(여기서 `c`는 샘플링하는 채널 수).

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqAInScanBegin`, `DaqAInScanContinue`, `DaqAInScanEnd`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

### USB-1608FS 차이점

어떤 면에서는 USB-1608FS가 1208FS보다 기능이 적습니다. 예를 들어 1208FS는 여러 채널을 임의의 순서로 샘플링할 수 있지만, 1608FS는 연속된 채널 순서로만 샘플링할 수 있습니다. 따라서 1608FS에서 이 함수가 순환(wrap)하도록 만들려면 *모든* 채널을 샘플링한 뒤 사용자가 요청하지 않은 데이터를 버리는 수밖에 없습니다. 이는 이해하기 어려운 성능 저하를 유발할 수 있으므로, 대신 사용자가 `FirstChannel`을 `LastChannel`보다 높게 설정할 수 없도록 안내하는 쪽을 택했습니다. 다음은 그 밖의 옵션 차이점입니다. 아래에 명시되지 않은 옵션은 1608FS에서도 1208FS와 동일하게 동작합니다.

- `options.channel`: 무시됩니다(경고가 출력됩니다). 1608FS에서는 이 방식을 아예 고려하지 마십시오. 설정이 지나치게 혼란스럽고 임의의 순서를 폴링할 수도 없으며, 비연속 채널을 원하는 경우 위 문단을 참고하십시오.
- `options.range`: 지정하는 경우 스칼라이거나 `options.FirstChannel:options.LastChannel` 벡터와 동일한 길이의 벡터여야 합니다. 값은 `0:7` 집합에 속해야 하며 1208FS와 마찬가지로 대응 채널의 원하는 이득(및 전압 범위)을 지정하지만, 매핑이 다릅니다. USB-1608FS에서 각 값의 의미는 다음과 같습니다:

```text
0 for Gain 1x (+/- 10 V),     1 for Gain 2x (+/- 5 V),
2 for Gain 4x (+/- 2.5 V),    3 for Gain 5x (+/- 2 V),
4 for Gain 8x (+/- 1.25 V),   5 for Gain 10x (+/- 1 V),
6 for Gain 16x (+/- 0.625 V), 7 for Gain 32x (+/- 0.3125 V)
```

`options.range`가 전달되면 이 함수가 대신 `DaqALoadQueue`를 호출합니다. 전달되지 않으면 이득을 변경하지 않으려는 것으로 가정하여 해당 함수를 호출하지 않습니다. 이득 값을 장치에서 읽어 올 수 없기 때문에 `DaqALoadQueue`를 호출하면 환경설정(preferences) 파일이 자동으로 생성되거나 수정됩니다.

- `options.FirstChannel` (`0`~`7`): 스캔의 첫 번째 채널입니다. 이 옵션을 전달하지 않으면 `0`으로 가정합니다.
- `options.LastChannel` (`options.FirstChannel`~`7`): 스캔의 마지막 채널입니다. 이 옵션을 지정하지 않으면 `options.FirstChannel` 하나만 샘플링하려는 것으로 가정합니다.
- `options.retrigger`: 1608FS에는 없는 옵션으로 보입니다. 이 옵션이 존재*할 수도* 있는지 확실치는 않습니다 — `"external sync"`라는 잠재적 옵션이 있으며 이것이 retrigger와 같을 수도 있습니다. 그러나 설령 그렇더라도 구현하지 않았습니다(아래 옵션의 수치적 정의 참고).
- `options.queue`: 마찬가지로 없는 옵션입니다. 사용하지 마십시오.

다음 옵션들은 1208FS에는 (같은 형태로) 존재하지 않으며, 모두 기본값이 `0`입니다:

- `options.burst`: `1`이면 버스트 모드(burst mode)로 데이터를 수집합니다. 단순히 `"options.immediate"`를 `1`로 설정하는 것과 정확히 어떤 차이가 있는지는 명확하지 않지만, 적어도 여러 채널에서 데이터를 더 빠르게 수집할 수 있습니다. 직접 테스트해 보지는 않았으나, 버스트 모드에서는 장치가 FIFO가 가득 찰 때까지 데이터를 수집하며 그전까지는 통신 시도를 무시할 수 있습니다.
- `options.ExternSync`: `1`이면 외부 동기화 신호를 사용합니다. 주로 두 대의 DAQ를 사용해 데이터를 동시에 수집하기 위한 기능으로 보입니다. 두 장치의 sync 단자를 연결하고 한쪽이 sync 신호를 출력하도록 구성한 뒤, 다른 장치에서 이 옵션을 `1`로 설정하면 해당 sync 신호를 수신해 그에 맞춰 데이터 수집 타이밍을 맞춥니다.
- `options.debug`: 정확히 무엇을 하는지 알 수 없습니다. 장치 사용자 매뉴얼에도 `"debug"` 항목은 전혀 등장하지 않습니다.

### 옵션 비트마스크 참고 (함수 수정용)

이 함수를 사용하는 데 아래 정보는 필요하지 않지만, 함수를 수정하려는 경우 유용할 수 있습니다. `PsychHID`를 통해 전달되는 옵션들은 단일 8비트 숫자로 결합됩니다. 알려진 비트 설정은 1208FS의 경우 다음과 같습니다:

- `1 (0x1)`: Execution Mode (`1`=counted, `0`=continuous)
- `2 (0x2)`: Transfer mode (`1`=immediate, `0`=blocked)
- `3 (0x4)`: Trigger mode (`1`=external, `0`=internal)
- `5 (0x10)`: Gain Queue mode (`1`=저장된 큐 사용, `0`=전달된 채널 사용)
- `6 (0x20)`: Retrigger mode (`1`=트리거 리셋, `0`=리셋 안 함)

1608FS의 경우는 다음과 같습니다:

- `1 (0x1)`: Execution Mode (`1`=counted, `0`=continuous)
- `2 (0x2)`: Burst Mode (`1`=burst I/O, `0`=normal I/O)
- `3 (0x4)`: Transfer mode (`1`=immediate, `0`=blocked)
- `4 (0x8)`: Trigger mode (`1`=external, `0`=internal)
- `5 (0x10)`: External sync (`1`=외부 동기 사용, `0`=사용 안 함); 위에서 언급했듯 retrigger 모드와 동일할 수 있음
- `6 (0x20)`: Debug mode (`1`=debug, `0`=non-debug) (동작 미상)

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 4/15/05 dgp: 여러 인자를 `"options"` 구조체로 병합.
- 4/25/05 dgp: `options.channel`, `options.range`, `options.sendChannelRange` 추가.
- 4/27/05 dgp: 리포트에 채널당 1샘플이 아니라 단일 샘플만 들어 있다는 점을 확인하고 즉시 전송 모드 수정.
- 8/26/05 dgp: Steve Van Hooser(`vanhooser@neuro.duke.edu`)의 제안에 따라 일련번호 추출 버그 수정.
- 8/26/05 dgp: Maria Mckinley(`<parody@u.washington.edu>`)가 제안한 Mac OS X Tiger 호환성 버그 수정 반영. Tiger에서 보고되는 USB-1208FS 출력 수가 변경됨 (`https://groups.yahoo.com/group/psychtoolbox/message/3614`).
- 1/02/07 mk: 245행에 `'persistent dinc'` 추가. Florian Stendel이 제안한 버그 수정.
- 1/x/08 mpr: USB-1608FS 사용을 위해 수정, `options.ReleaseTime` 추가; 기존 `low`·`high` Channel 용어가 상위/하위 바이트나 1208FS 핀아웃 도면의 high/low 채널과 혼동되기 쉬워 `First`와 `Last`로 변경.
- 3/14/08 mpr: 데이터가 폐기될 때 경고 추가.
- 3/15/09 mk: 포럼 메시지 9221에서 Peter Meilstrup이 제보하고 제안한 버그 수정에 따라 `timer_preload` 계산 변경(off-by-one 버그 존재).
- 3/24/12 mk: `options.livedata` 처리 추가 — DAQ 실행 중 데이터 조회 지원.
- 6/21/15 mk: 비용이 클 수 있는 `DaqALoadQueue` 호출을 건너뛸 수 있도록 1608-FS용 `options.sendChannelRange` 구현.
- 12/6/15 mk: `IndexRange` 할당 시 하드코딩된 범위 대신 `interfaceID` 오름차순으로 인터페이스를 선택하도록 변경. Linux나 Windows에서는 변화가 없겠지만, 다루기 까다로운 OSX에서 도움이 될 수 있음.
- 9/24/16 js: `options.begin`이 참일 때 Daq 장치의 일련번호를 기억해 동일한 일련번호를 가진 장치 ID만 사용하도록 수정(같은 시스템에 여러 장치 연결 가능). 리포트 연속성과 무관하게 모든 데이터를 보존하는 선택적 필드 `options.nodiscard` 추가.
- 9/26/16 mk: MATLAB R2013a 이상에서 동작하도록 비-USB 1608FS의 12비트 차동 채널 처리에 쓰이던 폐지된 `bitcmp` 함수 교체(미테스트).
- 5/17/23 mk: 2개 이상 입력 채널로 `DaqAInScanContinue`를 `livedata` 모드에서 사용할 때 발생하는 데이터 손실/데이터 정렬 오류 수정 시도 (`https://psychtoolbox.discourse.group/t/sampling-frequency-of-analogue-input/4780/10` 참고).

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAInScan.m`
