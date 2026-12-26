# Screen('LoadCLUT')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-LoadCLUT
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('LoadCLUT')` 문서 전체 요약·재구성 (호출 시그니처, 레거시 호환용 래퍼 성격과 `LoadNormalizedGammaTable` 권장 사항, `clut` 행렬 규격과 `startEntry` 부분 갱신, `bits`와 `max` 값 범위 및 기본값, `oldclut` 조회·반환 동작, MacOS-X·Linux vs Microsoft Windows의 CLUT 제한 차이, 관련 함수). 단, `ScreenNumber`에 **온스크린 창** 핸들 허용 여부, `bits`의 전체 허용 범위, `oldclut`의 구체적 크기·스케일, CLUT 적용 타이밍(즉시 vs 다음 **수직 귀선(vertical retrace)** / `Flip`), 256행 초과 RAMDAC 환경 동작은 원문 미기재(`미확인`).

## 개요

`Screen('LoadCLUT')`는 지정한 스크린의 하드웨어 감마 테이블(CLUT, Color Lookup Table)을 로드하거나 조회하는 `Screen` 하위 명령입니다.

```matlab
oldclut = Screen('LoadCLUT', ScreenNumber [, clut] [, startEntry=0] [, bits=8]);
```

> **주의 (레거시 호환 전용)**: `LoadCLUT`은 오래된 OS-9 PTB 및 구형 Windows PTB 코드를 계속 동작시키기 위해 유지되는 함수이며, 내부적으로는 `LoadNormalizedGammaTable`의 래퍼(wrapper)에 불과합니다. **새 코드에서는 `LoadNormalizedGammaTable`을 사용해야 합니다.** `LoadNormalizedGammaTable`은 `0.0`~`1.0` 정규화 값을 사용하므로 실제 DAC 해상도를 알지 못하더라도 DAC 해상도에 독립적으로 항상 가능한 최고 해상도의 감마 테이블을 제공합니다.

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `ScreenNumber` | (필수) | 하드웨어 감마 테이블을 로드하거나 조회할 대상 스크린 번호 |
| `clut` | 생략 시 조회 전용 (선택) | 로드할 새 하드웨어 감마 테이블 행렬. `1`행 ~ `(256 - startEntry)`행, `3`열(`1열 = Red`, `2열 = Green`, `3열 = Blue`)으로 구성. 생략하면 기존 CLUT만 반환 |
| `startEntry` | `0` (선택) | 하드웨어 CLUT을 덮어쓰기 시작할 색상 인덱스. 생략 시 인덱스 `0`부터 덮어씀 |
| `bits` | `8` (선택) | 그래픽 하드웨어 RAMDAC이 지원하는 비트 해상도. Psychtoolbox가 RAMDAC 비트 해상도를 자동으로 알 수 없으므로 사용자가 지정해야 하며, 생략 시 안전한 기본값 `8`비트 적용 |
| `oldclut` (반환) | (선택) | 갱신 이전의 기존 CLUT. `clut`을 전달하지 않으면 현재 CLUT만 조회하여 반환 |

## `clut` 행렬 규격 및 `bits` 값 범위

- **행·열 구성**: 각 행은 단일 색상 인덱스 값에 대응하며, 해당 색상의 픽셀을 출력할 때 사용할 Red(1열)·Green(2열)·Blue(3열) 값을 담습니다. 하드웨어 CLUT의 일부 색상 인덱스만 갱신하고 싶다면 `startEntry`와 함께 필요한 몇 개 행만 담은 `clut`을 전달할 수 있습니다.
- **값 범위 (`0` ~ `max`)**: 테이블의 모든 값은 `0`(어두운 픽셀)에서 `max`(최대 DAC 출력 강도) 사이여야 하며, `max`는 그래픽 하드웨어 RAMDAC의 비트 해상도(`bits`)에 따라 결정됩니다.
- **원문에 명시된 `bits`별 `max` 예시**:
  - `8` bits (기본값) → `max = 255`
  - `9` bits → `max = 511`
  - `10` bits → `max = 1023`
  - `12` bits → `max = 4095`

## 운영체제별 제한 사항

- **MacOS-X 및 Linux**: 임의의(arbitrary) CLUT 테이블을 모두 받아들이므로 빠른 CLUT 애니메이션에 적합합니다.
- **Microsoft Windows**: 단조 증가(monotonically increasing)하는 값으로 구성된 테이블만 유효한 것으로 간주하며, 그 밖의 테이블은 운영체제가 거부합니다. 원문은 이를 Microsoft 시스템 설계자의 `"incredibly wise decision ... :("`라고 반어적으로 언급하며 Psychtoolbox 측에서 우회할 방법이 없다고 설명합니다. 따라서 Windows에서는 CLUT 애니메이션 용도로 사용할 수 없고, 디스플레이 장치의 선형화(linearizing) 또는 캘리브레이션(calibrating) 용도로만 사용할 수 있습니다.
- **[역주]** 원문에 다음과 같은 표기·문체 특이점이 있습니다:
  1. `"Red- green- and blue values"`에서 `Red`만 대문자로 쓰이고 `Red-`와 `green-` 사이의 쉼표가 빠져 있습니다(`red, green, and blue values`).
  2. `"8-Bits"`(하이픈 및 대문자 `B`), `"clut-tables"`(불필요한 하이픈), `"MacOS-X"`(구 명칭 표기, 현 macOS) 등 표기가 혼용되어 있습니다.
  3. Windows 단조 증가 제약 설명의 `"this incredibly wise decision of the Microsoft system designers :("`는 원문 작성자의 반어적 표현과 이모티콘을 그대로 반영한 것입니다.
  4. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.

## 원문 미확인 사항

- `ScreenNumber` 자리에 스크린 번호 대신 **온스크린 창** 핸들을 전달할 수 있는지 여부: `미확인`
- `bits` 인자에 지정할 수 있는 전체 허용 범위(원문에는 `8`, `9`, `10`, `12`비트 예시만 기재): `미확인`
- `oldclut` 반환값의 정확한 행 수와 값 스케일(항상 지정한 `bits` 기준인지 여부) 및 `startEntry`로 부분 갱신 시 반환 범위: `미확인`
- 새 `clut`이 하드웨어에 반영되는 정확한 시점(즉시 적용 vs 다음 **수직 귀선(vertical retrace)** 또는 `Flip` 동기화 여부): `미확인`
- 256개를 초과하는 엔트리를 가진 RAMDAC 환경에서 `(256 - startEntry)`행 제한의 동작: `미확인`

## 관련 함수

- `LoadNormalizedGammaTable`, `ReadNormalizedGammaTable`
