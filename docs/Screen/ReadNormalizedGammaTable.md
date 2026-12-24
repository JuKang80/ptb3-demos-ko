# Screen('ReadNormalizedGammaTable')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ReadNormalizedGammaTable
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('ReadNormalizedGammaTable')` 문서 전체 요약·재구성 (지정 화면·창의 정규화 감마 테이블 조회, `dacbits`·`reallutsize` 선택 반환값 및 OS별 신뢰도, macOS·GNU/Linux에서의 `physicalDisplay` 기본값과 다중 디스플레이 동작). 단, 반환 감마 테이블의 행렬 크기·값 범위, Windows에서의 `reallutsize` 및 `physicalDisplay` 동작, Linux 출력 인덱스 시작 번호는 원문 미기재(`미확인`).

## 개요

`Screen('ReadNormalizedGammaTable')`은 지정한 화면 또는 창(`windowPtrOrScreenNumber`)의 감마 테이블(`gammatable`)을 읽어 반환하며, 선택적으로 비디오 DAC 출력 해상도와 하드웨어 LUT(lookup table) 슬롯 수도 함께 조회합니다.

```matlab
[gammatable, dacbits, reallutsize] = ...
    Screen('ReadNormalizedGammaTable', windowPtrOrScreenNumber [, physicalDisplay]);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | (필수) | 감마 테이블을 읽을 대상 창 핸들 또는 화면 번호(단, macOS에서 `physicalDisplay = 1`일 때는 창 핸들이 아닌 실제 화면 번호만 허용) |
| `physicalDisplay` | macOS: `0`, GNU/Linux: `-1` | 다중 디스플레이·미러링 환경에서 물리 디스플레이 또는 개별 비디오 출력을 지정하는 선택 인자 |
| `gammatable` | — | 지정한 화면·창에서 읽어 온 감마 테이블 |
| `dacbits` | — | (선택) 비디오 DAC의 출력 해상도. 실제 해상도를 조회할 수 없으면 "알 수 없음(Don't know)"을 뜻하는 `0` 반환 |
| `reallutsize` | — | (선택) 하드웨어 룩업 테이블(LUT)의 실제 슬롯 개수 |

## 반환값 및 OS별 주의사항

- **`dacbits` 신뢰도**: 실제 비디오 DAC 해상도를 조회할 수 없으면 `dacbits = 0`을 반환합니다. 원문 기준으로 **현재 어떤 운영체제도 신뢰할 수 있는 `dacbits` 값을 보고하지 않습니다.**
- **`reallutsize` 지원 OS**: 현재 `OS-X`와 `Linux`만 실제 하드웨어 LUT 크기를 보고합니다.
- **감마 테이블 형식 안내**: 원문 그대로 반환되는 테이블 형식과 감마 테이블 관련 추가 설명은 `Screen('LoadNormalizedGammaTable')` 도움말을 참고하도록 안내합니다(`"for infos about the format of the returned table"`).
  - **[역주]** 원문에 불가산 명사 `info`/`information`의 비표준 복수형 `"infos"`가 쓰였습니다. 또한 문서 전반에서 `"OS-X"`·`"MacOS-X"`(현행 `macOS`), `"Linux"`·`"GNU/Linux"`, `"gamma table"`·`"gamma-tables"` 표기가 혼용되어 있습니다.

## `physicalDisplay` OS별 동작

- **macOS (`MacOS-X`)**: 기본값은 `0`이며, `1`로 설정하면 논리 디스플레이 대신 **물리적으로 존재하는 디스플레이 장치** 중에서 대상을 선택합니다.
  - 이 경우 `windowPtrOrScreenNumber`는 창 인덱스가 아니라 **실제 화면 번호**여야 합니다.
  - 복제(`clone`) 또는 미러 모드(`mirror mode`) 구성에서는 논리 디스플레이가 하나뿐이지만 물리 디스플레이는 여러 개가 서로 화면을 복제하므로, 원문 그대로 여러 물리 디스플레이에 서로 다른 감마 테이블을 지정하려는 상황(`"if you want to assign different gamma-tables to multiple displays"`)에서 중요합니다.
    - **[역주]** 원문은 `"assign"`(할당)이라고 서술하지만 `ReadNormalizedGammaTable` 자체는 읽기 전용 함수입니다. 미러 모드에서 물리 디스플레이별 감마 테이블을 구분해 읽고 `Screen('LoadNormalizedGammaTable')`로 각각 적용하는 작업 흐름을 염두에 둔 설명으로 이해하면 됩니다.
  - 물리 디스플레이와 논리 디스플레이는 화면 번호 체계가 다르며, 물리 디스플레이 인덱스 목록은 `Screen('Screens', 1);`으로 확인할 수 있습니다.
- **GNU/Linux**: 다중 디스플레이 모드에서 감마 테이블을 읽어 올 **개별 비디오 출력**을 선택합니다.
  - Linux에서는 하나의 화면(screen)이 여러 비디오 디스플레이로 출력될 수 있으므로, 이 인자로 각 디스플레이의 감마 테이블을 개별 조회할 수 있습니다.
  - 기본값은 `-1`이며, 지정한 화면의 **기본(primary) 출력** 감마 테이블을 읽습니다.

## 원문 미확인 사항

- `gammatable` 행렬의 차원(행·열 수)과 정규화 값 범위(원문은 `Screen('LoadNormalizedGammaTable')` 참조만 안내): `미확인`
- Windows 환경에서 `reallutsize`의 반환값 및 `physicalDisplay` 인자의 지원 여부·기본값: `미확인`
- GNU/Linux에서 `physicalDisplay`에 전달하는 개별 비디오 출력 인덱스의 시작 번호(0 기반 여부)와 목록 조회 방법: `미확인`
- 최신 운영체제 버전에서의 `dacbits`·`reallutsize` 보고 지원 변화 여부: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen('LoadNormalizedGammaTable')`, `Screen('Screens', 1)` 언급)
