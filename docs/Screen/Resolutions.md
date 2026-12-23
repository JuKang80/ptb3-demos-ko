# Screen('Resolutions')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Resolutions
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('Resolutions')` 문서 전체 요약·재구성 (화면·출력별 지원 디스플레이 설정 목록 조회, `outputId`의 Linux 전용 동작, 구조체 배열 반환, 색 깊이별(`32`/`24`/`16`/`8 bpp`) 제약 및 주의사항, Windows 호환성 경고, `PsychOneLiners` 헬퍼 안내). 단, 반환 구조체의 정확한 필드명·타입, `outputId` 인덱싱 기준, `PsychOneLiners` 내 개별 함수명, Windows 미지원 시 반환값은 원문 미기재(`미확인`).

## 개요

`Screen('Resolutions')`는 지정한 화면(`screenNumber`)과 선택적 디스플레이 출력(`outputId`)에서 지원하는 모든 유효한 디스플레이 설정 조합(해상도, 색 깊이, **주사율(refresh rate)**) 목록을 구조체 배열로 조회합니다. 조회한 조합 중 하나를 실제 디스플레이에 적용할 때는 `Screen('Resolution')` 명령을 사용합니다.

```matlab
resolutions = Screen('Resolutions', screenNumber [, outputId]);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `screenNumber` | (필수) | 지원 디스플레이 설정을 조회할 화면 번호 |
| `outputId` | (선택, 생략 시 통합 설정 반환) | 특정 디스플레이 출력 지정자. 현재 **Linux에서만 반영**되며 다른 운영체제에서는 무시됨 |
| `resolutions` | — | 유효한 해상도·색 깊이·**주사율(refresh rate)** 조합 하나씩을 담은 구조체(struct) 배열 |

- **`outputId` 생략 시**: 해당 화면의 통합 설정(unified settings)을 반환합니다.
- **반환 구조체 필드**: 원문은 각 구조체가 해상도, 색 깊이, **주사율(refresh rate)**의 유효한 조합을 설명하며 필드는 직관적(`"Fields are self explanatory."`)이라고만 서술하고, 개별 필드명은 본문에 나열하지 않습니다.

## 색 깊이(`bpp`) 변경 시 주의사항

원문은 특별한 이유가 없다면 색 깊이(원문 표기: `"newPixelSize"`)는 가급적 변경하지 말 것을 권고합니다.

- **[역주]** `Screen('Resolutions')`는 설정을 조회하는 함수이지만, 원문은 `Screen('Resolution')`의 색 깊이 변경 인자명인 `"newPixelSize"`를 그대로 인용해 색 깊이 선택 시 주의사항을 설명하고 있습니다.

| 색 깊이 | 원문 안내 및 제약 |
|---|---|
| **`32 bpp` / `24 bpp`** | 일반적인 기본 설정. CLUT 애니메이션(원문 표기: `clut animation`)을 사용할 때도 **`32 bpp`** 사용 권장 |
| **`16 bpp`** | 알파 블렌딩(alpha-blending)이 비활성화되며, 색상 채널당 **`5`비트**로 색 해상도가 크게 저하됨 |
| **`8 bpp`** | `MacOS/X`에서는 전혀 지원되지 않으며, 그 외 모든 시스템에서도 화면 깨짐/아티팩트(artifacts)가 발생함 |

- **[역주]** 원문에서 macOS의 구 명칭인 `"MacOS/X"`를 사용했고, 약어 `CLUT`를 소문자 `"clut"`로 표기했습니다.

## 플랫폼 제약 및 편의 함수 안내

- **MS-Windows 호환성**: 모든 `MS-Windows` 환경에서 이 함수가 정상 동작하지 않을 수 있으며 환경에 따라 결과가 다를 수 있습니다(`"your mileage may vary"`).
- **고수준 헬퍼 함수 권장**: Psychtoolbox의 `PsychOneLiners` 디렉터리에는 해상도 전환을 단순화해 주는 여러 헬퍼 함수가 있으며, 원문 그대로 저수준 `Screen` 디스플레이 설정 함수보다 더 편리할 수 있다고 안내합니다(`"That functions are probably more convenient to use than the low-level Screen functions for display settings..."`).
  - **[역주]** 원문 `"That functions are..."`는 복수 명사 `"functions"` 앞에 단수 지시대명사 `"That"`이 쓰인 수 일치 오류입니다(올바른 표기는 `"Those functions are..."`).

## 원문 미확인 사항

- 반환 구조체 배열 `resolutions`의 정확한 필드명과 데이터 타입(원문은 `"Fields are self explanatory"`라고만 기재): `미확인`
- `outputId`의 번호 체계(0-기반 여부) 및 유효한 `outputId` 조회 방법: `미확인`
- `PsychOneLiners` 디렉터리 내 해상도 전환 헬퍼 함수의 구체적인 이름 목록: `미확인`
- `MS-Windows`에서 함수가 동작하지 않을 때의 반환 형태(빈 배열 반환인지 오류 발생인지 여부): `미확인`

## 관련 함수

- `Screen('Resolution')`
