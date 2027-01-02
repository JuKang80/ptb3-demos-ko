# DaqAIn — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqAIn
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqAIn — 아날로그 입력 채널 단발 전압 읽기](../../docs/PsychHardware/DaqAIn.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
v = DaqAIn(DeviceIndex, channel, range [, DoNotCalibrate])
```

아날로그 입력을 수행합니다.

### USB-1208FS

- `v`: 측정된 전압(볼트 단위)이며, 데이터를 수신하지 못한 경우 `NaN`입니다.
- `DeviceIndex`: 작은 정수로, `PsychHID('Devices')`가 반환한 배열에서 원하는 Daq 장치의 인터페이스 0에 해당하는 HID 장치를 지정하는 배열 인덱스입니다.
- `channel` (`0`~`15`): 다양한 단극(single-ended) 또는 차동(differential) 측정 중 하나를 선택합니다.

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

- `range` (`0`~`7`): 이득(gain)과 이에 따른 전압 범위를 설정합니다.
  - 단극 측정(채널 `8`~`15`)에서는 범위가 항상 `±10 V`이며, `0` 이외의 범위를 설정하려 하면 보통 포화(saturation)가 발생하므로 이 함수에서 `range`를 설정해도 아무 효과가 없습니다.
  - 차동 측정(채널 `0`~`7`)에서는 이 함수에 입력하는 `range`와 생성되는 출력 범위 간의 매핑이 다음과 같습니다:
    - `0`: Gain 1x (`±20 V`)
    - `1`: Gain 2x (`±10 V`)
    - `2`: Gain 4x (`±5 V`)
    - `3`: Gain 5x (`±4 V`)
    - `4`: Gain 8x (`±2.5 V`)
    - `5`: Gain 10x (`±2 V`)
    - `6`: Gain 16x (`±1.25 V`)
    - `7`: Gain 20x (`±1 V`)
- `DoNotCalibrate`: 1208FS에서는 아무 효과가 없습니다.

### USB-1608FS

단극 입력만 정의되어 있으므로 `channel`은 `0`부터 `7`까지의 정수로 제한됩니다. 이득이 네 가지 값으로만 제한된다고 적힌 매뉴얼은 무시하십시오. 다음 매핑을 발견해 준 Linux 커뮤니티에 감사드립니다:

- `0`: Gain 1x (`±10 V`)
- `1`: Gain 2x (`±5 V`)
- `2`: Gain 4x (`±2.5 V`)
- `3`: Gain 5x (`±2 V`)
- `4`: Gain 8x (`±1.25 V`)
- `5`: Gain 10x (`±1 V`)
- `6`: Gain 16x (`±0.625 V`)
- `7`: Gain 32x (`±0.3125 V`)

- `DoNotCalibrate` (`0` 또는 `1`): `0`이 아니면 보정 측정(`DaqCalibrateAIn` 참고)에서 얻은 정보를 사용하지 않습니다. 일반 사용자가 이 함수를 호출할 때는 거의 항상 `0`이어야 합니다(따라서 기본값은 `0`입니다). 이 플래그는 보정 데이터를 수집할 목적을 위해 만들어졌습니다. 그렇지 않으면 후속 보정 측정이 기존 피팅 결과 위에 다시 피팅을 수행하는 문제가 생깁니다.

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`, `DaqTest`, `PsychHIDTest`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

### 변경 이력

- 4/15/05 dgp: 최초 작성.
- 1/21/07 asg: 16번째 비트가 데이터 비트가 아니라 부호 비트(sign bit)임을 반영해 정규화 값을 `2^16`에서 `2^15`로 변경하고 `"range"` 값 도움말 수정.
- 6/17/07 mk: 음수 전압에 대한 올바른 부호 처리 추가.
- 12/2x/07–1/x/08 mpr: USB-1608FS와 동작하도록 수정하고 일부 용어 변경(특히 MATLAB 내장 함수인 `"sign"`과의 이름 충돌 제거).
- 6/07/13 mk: 견고성 개선 — 데이터 미수신 시 재시도 추가, 조용히 `NaN`을 반환하며 실패하는 대신 오류 발생 시 중단하는 적절한 오류 처리 추가 및 코드 정리.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqAIn.m`
