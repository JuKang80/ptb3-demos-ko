# Screen('LoadNormalizedGammaTable')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-LoadNormalizedGammaTable
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('LoadNormalizedGammaTable')` 문서 전체 요약·재구성 (`table` 행렬 규격과 정규화 범위, OS별 행 수 제한, `loadOnNextFlip` 0~2 모드, macOS·Linux X11의 `physicalDisplay` 지정, `ignoreErrors`와 반환값, OS별 단조성 제약 및 CLUT 애니메이션 권고). 단, `ignoreErrors` 생략 시 기본값, Windows의 `physicalDisplay` 지원 여부, `loadOnNextFlip > 0` 시 `success` 반환값, `loadOnNextFlip == 2`의 `nrows` 규격은 원문 미기재(`미확인`).

## 개요

`Screen('LoadNormalizedGammaTable')`은 지정한 스크린 또는 창(`windowPtrOrScreenNumber`)에 정규화된 하드웨어 감마 테이블(gamma table)을 로드합니다.

```matlab
[oldtable, success] = Screen('LoadNormalizedGammaTable', windowPtrOrScreenNumber, table [, loadOnNextFlip][, physicalDisplay][, ignoreErrors]);
```

## 주요 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 감마 테이블을 적용할 **온스크린 창** 핸들 또는 스크린 번호 (macOS에서 `physicalDisplay = 1`이면 반드시 실제 스크린 번호여야 함) |
| `table` | (필수) | `nrows행 × 3열` 정규화 감마 테이블 행렬 (값 범위 `0.0`~`1.0`) |
| `loadOnNextFlip` | `0` | 감마 테이블 적용 시점 및 대상 지정 (`0`: 다음 **수직 귀선(vertical retrace)**, `1`: 다음 `Flip`과 동기화, `2`: `Bits++` 등 특수 디스플레이 장치 또는 CLUT 매핑) |
| `physicalDisplay` | macOS `0` / Linux X11 `-1` | 다중 디스플레이 환경에서 물리 디스플레이 또는 비디오 출력 선택 |
| `ignoreErrors` | `미확인` | `1`로 설정 시 즉시 갱신(`loadOnNextFlip == 0`)이 OS에 거부되어도 스크립트를 중단하지 않고 계속 진행 (`loadOnNextFlip > 0`에서는 무시됨) |
| `oldtable` (반환 1) | (선택) | 갱신 이전의 기존 감마 테이블 |
| `success` (반환 2) | (선택) | 즉시 갱신(`loadOnNextFlip == 0`) 시 성공이면 **`1`**, OS 거부 등으로 실패하면 **`0`** |

## `table` 규격 및 OS별 행 수(`nrows`) 제한

- **행렬 구조 (`nrows행 × 3열`)**: 각 행은 프레임버퍼의 단일 색상 인덱스 값에 대응하며, 출력에 사용할 색상 강도를 **1열 = Red, 2열 = Green, 3열 = Blue** 순서로 담습니다.
- **값 범위와 DAC 매핑**: 모든 값은 **`0.0`**(어두운 픽셀)에서 **`1.0`**(최대 강도) 사이여야 합니다. 이 값은 하드웨어 DAC가 구현할 수 있는 정밀도(보통 **`8`~`10`비트**)로 매핑됩니다.
  - 예: `table(127,1) = 0.67` → 적색 색상 값 127을 최대 적색 건(red-gun) 강도의 67%로 출력.
  - 예: `table(32,3) = 0.11` → 청색 색상 값 32를 최대 청색 건(blue-gun) 강도의 11%로 출력.
- **일반 소비자용 GPU 행 수**: 보통 **`256`행**이 요구됩니다.
- **OS별 `nrows` 제한 (`loadOnNextFlip < 2`로 그래픽 카드 감마 테이블을 갱신할 때)**:
  - **MS-Windows**: **`256`행** 테이블만 허용됩니다.
  - **OS-X (macOS)**: `256`행 외에 **`512`, `1024`, `2048`, ..., `65535`행**도 전달할 수 있으나, 극소수 특수 용도에서만 의미가 있습니다.
  - **Linux/X11**: 일부 전문가용 그래픽 카드(예: 일부 NVidia QuadroFX 카드)에서는 OS/X와 유사하게 `256`행 초과 테이블을 전달할 수 있습니다.
- **[역주]** 원문에 (1) `"Red- green- and blue values"`(대소문자 혼용 및 쉼표 누락), (2) `"hardwares DAC's"`(소유격 아포스트로피 누락 및 복수형 아포스트로피 오용, 정확한 표기 `"hardware's DACs"`), (3) `"graphics cards gamma table"`(소유격 아포스트로피 누락), (4) `"the graphis card"`(`"graphics"`의 오타), (5) `"OS-X"`, `"OS/X"`, `"MacOS-X"`, `"OSX"`의 4가지 OS 표기 혼용이 있습니다.

## `loadOnNextFlip` 동작 모드

| `loadOnNextFlip` | 동작 |
|---|---|
| `0` (**기본값**) | 다음 **수직 귀선(vertical retrace)** 시점에 감마 테이블 갱신 (그래픽 드라이버가 **수직 귀선(vertical retrace)** 동기화를 지원하지 않으면 즉시 갱신) |
| `1` | `windowPtrOrScreenNumber`에 **온스크린 창** 인덱스를 전달한 경우 즉시 갱신하지 않고 다음 `Screen('Flip', windowPtrOrScreenNumber)` 실행 시점에 적용. 시각 자극 변경과 감마 테이블 변경을 서로, 그리고 **수직 귀선(vertical retrace)**에 동기화할 때 사용 |
| `2` | 그래픽 카드가 아니라 `Bits++` 박스 같은 특수 디스플레이 장치의 하드웨어 테이블에 로드. CLUT 애니메이션용 CLUT 로드에도 사용 가능 (`help PsychImaging`의 `'EnableCLUTMapping'` 절 참고) |

- **[역주]** (1) `loadOnNextFlip = 1` 본문에서는 인자명을 `'ScreenNumber'`라고 적었으나 함수 시그니처의 인자명은 `'windowPtrOrScreenNumber'`입니다. (2) `loadOnNextFlip = 2` 원문에 `"clut's"`(복수형 아포스트로피 오용, 정확한 표기 `"CLUTs"`) 및 `"in the 'help PsychImaging'"`(불필요한 관사 `the`)이 있습니다.

## 다중 디스플레이 (`physicalDisplay`) 및 오류 처리 (`ignoreErrors`)

- **macOS (`physicalDisplay`, 기본값 `0`)**:
  - `1`로 설정하면 `windowPtrOrScreenNumber`(반드시 창 인덱스가 아닌 **실제 스크린 번호**여야 함)가 논리 장치 대신 물리적으로 연결된 디스플레이 장치를 선택합니다.
  - `clone` 또는 `mirror mode` 구성에서는 논리 디스플레이가 하나뿐이지만 물리 디스플레이가 여러 개이므로, 각 물리 디스플레이에 서로 다른 감마 테이블을 지정할 때 유용합니다.
  - 물리 디스플레이와 논리 디스플레이의 스크린 번호 체계는 다르며, 물리 디스플레이 인덱스 목록은 `Screen('Screens', 1)`으로 조회합니다.
- **GNU/Linux X11 (`physicalDisplay`, 기본값 `-1`)**:
  - 하나의 스크린이 여러 비디오 디스플레이로 출력할 수 있으므로, 멀티 디스플레이 모드에서 감마 테이블을 적용할 개별 비디오 출력을 선택합니다.
  - 기본값 **`-1`**은 해당 스크린의 모든 출력에 동일한 감마 테이블을 적용합니다.
- **`ignoreErrors`**:
  - `1`로 설정하고 즉시 갱신(`loadOnNextFlip == 0`)을 요청했을 때 OS가 감마 테이블 갱신을 거부하더라도 스크립트를 중단하지 않고 진행합니다. 이때 2번째 반환값 `success`가 **`1`**(성공) 또는 **`0`**(거부)을 보고합니다.
  - 지연 갱신(`loadOnNextFlip > 0`)에서는 `ignoreErrors`가 무시됩니다.
  - **[역주]** 반환값 설명 원문에 `"ie 'loadOnNextFlip' == 0"`(표준 표기 `"i.e.,"`의 마침표 누락)가 있습니다.

## OS별 제약 사항 및 CLUT 애니메이션 주의

- **macOS 및 Linux/X11**: 임의의 감마 테이블을 허용해 CLUT 애니메이션에 쓸 수 있지만, 원문은 CLUT 애니메이션 자체를 가급적 피할 것을 권고합니다(오늘날 거의 항상 잘못된 접근 방식). 꼭 필요하다면 크로스 플랫폼 호환성과 신뢰할 수 있는 타이밍을 제공하는 `PsychImaging(...'EnableCLUTMapping'...)` 방식을 권장합니다.
- **Microsoft Windows**: **단조 증가(monotonically increasing)** 값의 테이블만 유효하며 그 외 테이블은 OS가 거부합니다. 따라서 CLUT 애니메이션에는 부적합하고 디스플레이 선형화·보정 용도로만 사용할 수 있습니다. 또한 단조성 외에도 알려지지 않은 추가 OS 제약이 있어 일반적인 감마 보정 테이블과 다른 형태는 문제를 일으킬 수 있습니다.
- **Linux (Wayland)**: 현재 Wayland 디스플레이 서버를 사용하는 Linux 환경에서도 Windows와 유사한 제약이 적용됩니다.

## 원문 미확인 사항

- `ignoreErrors` 생략 시 기본값(문맥상 `0`이나 원문 미명시): `미확인`
- Microsoft Windows 환경에서 `physicalDisplay` 인자 지원 여부 및 기본값: `미확인`
- 지연 갱신(`loadOnNextFlip > 0`) 호출 시 2번째 반환값 `success`의 반환값과 의미: `미확인`
- `loadOnNextFlip == 2` 모드에서 허용되는 `table` 행 수(`nrows`) 제한: `미확인`

## 관련 함수

- `ReadNormalizedGammaTable`
