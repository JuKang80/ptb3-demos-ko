# Gestalt

- **원문 URL**: https://psychtoolbox.org/docs/Gestalt
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Gestalt` 문서 전체 요약·재구성 (호출 문법, OS X의 Macintosh 시스템 함수 `Gestalt` 조회 동작, `sysa` 예시, Carbon Gestalt 오류 코드 4종, MATLAB 6.0 이상에서의 Psychtoolbox `Gestalt`와 기존 MATLAB `Gestalt` 차이점 및 `'Version'` 조회 구조체 예시, OS 9·Windows 지원 여부, 관련 함수). 단, Linux 및 최신 macOS(Intel/Apple Silicon)·GNU Octave 지원 여부와 잘못된 길이의 `selector` 입력 시 동작은 원문 미기재(`미확인`).

## 개요

`Gestalt`는 OS X에서 동일한 이름의 Macintosh 시스템 함수인 `Gestalt`를 호출하여 컴퓨터의 특정 하드웨어·시스템 기능을 조회하는 범용 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/Gestalt.m`)

```matlab
gestaltBits = Gestalt(selector)
```

| 구분 | 이름 | 설명 |
|---|---|---|
| 입력 | `selector` | 조회할 기능을 식별하는 **4문자(four-character) 문자열** (또는 Psychtoolbox `Gestalt` 모듈 정보 조회용 `'Version'`) |
| 출력 | `gestaltBits` | 정상 조회 시 결과를 담은 **32원소 `logical` 배열**. Carbon `Gestalt` 호출에서 오류가 발생하면 `logical` 배열 대신 오류 코드를 `double`로 반환 |

## 사용 예시 및 셀렉터 참조 (OS X)

원문은 시스템 아키텍처 셀렉터 `'sysa'`를 조회하는 예시를 제시합니다.

```matlab
gestaltbits = Gestalt('sysa');
```

- `680x0` 기반 Macintosh에서 실행하면 `gestaltbits(32)`가 `1`이 되고, `PowerPC` 기반 Macintosh에서 실행하면 `gestaltbits(31)`이 `1`이 됩니다.
- 4문자 셀렉터 코드 전체 목록은 Apple의 *Carbon Gestalt Manager Reference* (`http://developer.apple.com/`)를 참고하도록 안내합니다.
- **[역주]** 원문 예시 코드는 함수명을 소문자 `gestalt('sysa')`로 적고 있어 상단 문법 표기(`Gestalt(selector)`)와 대소문자가 다릅니다. 대소문자를 구분하는 환경에서는 `Gestalt`로 호출해야 합니다. 또한 원문 본문과 출력 예시에 `[PowerPC](PowerPC)`, `'[Gestalt](Gestalt)'`처럼 위키/마크다운 변환 링크 표기가 그대로 노출되어 있으며, 안내된 Carbon API 문서와 `OS X`·`OS 9` 설명은 2004년 기준 구 플랫폼 정보입니다.

## 오류 코드

Carbon `Gestalt` 호출이 오류를 반환하면 `Gestalt`는 32원소 `logical` 배열 대신 `double` 형 오류 코드를 반환합니다. 원문에 기재된 오류 코드는 다음과 같습니다.

| 상수명 | 오류 코드 | 설명 |
|---|---|---|
| `gestaltUnknownErr` | `-5550` | 알 수 없는 오류 |
| `gestaltUndefSelectorErr` | `-5551` | 정의되지 않은 셀렉터가 Gestalt Manager에 전달됨 |
| `gestaltDupSelectorErr` | `-5552` | 이미 존재하는 항목을 중복 추가하려 함 |
| `gestaltLocationErr` | `-5553` | `Gestalt` 함수 포인터가 시스템 힙(system heap)에 존재하지 않음 |

## Psychtoolbox `Gestalt`와 기존 MATLAB `Gestalt`의 차이

MATLAB `6.0` 이상에서는 Psychtoolbox가 기존 MATLAB의 `Gestalt`와 호환되는 자체 구현을 제공합니다. 원문은 두 구현 사이의 차이점을 다음 두 가지로 정리합니다.

1. **`'Version'` 인자 지원**: Psychtoolbox `Gestalt`에 `'Version'`을 전달하면 모듈 자체의 정보를 담은 구조체(`struct`)를 반환합니다. 원문 예시에 나타난 필드는 다음과 같습니다.
   - `version` (예: `'1.0.3.62269826'`), `major` (`1`), `minor` (`0`), `point` (`3`), `build` (`62269826`)
   - `date` (예: `'Dec  7 2004'`), `time` (예: `'17:10:26'`)
   - `module`, `project` (`'OpenGL Psychtoolbox'`), `os` (`'Apple OS X'`), `language` (`'MATLAB'`), `authors` (`[1x1 struct]`)
2. **오류 코드 반환 범위**: Psychtoolbox `Gestalt`는 **모든** `Gestalt` 오류 발생 시 오류 코드를 반환합니다. 반면 기존 MATLAB `Gestalt`는 오류 코드 `-5551`에 대해 오류 코드를 반환하며, 그 밖의 오류 코드에 대한 동작은 알려지지 않았습니다.

## 운영체제별 지원 현황

| 운영체제 | 원문 기재 내용 |
|---|---|
| OS X | Carbon `Gestalt` 호출 지원 (MATLAB `6.0` 이상에서는 Psychtoolbox가 제공) |
| OS 9 | MATLAB `6.0` 미만 버전에서는 MATLAB 자체가 `Gestalt`를 제공 |
| Windows | `Gestalt`는 존재하지 않음 |
| Linux | 원문 미기재 (`미확인`) |

## 원문 미확인 사항

- Linux 환경에서의 제공·지원 여부: `미확인`
- 최신 macOS(Intel / Apple Silicon) 및 최신 MATLAB·GNU Octave 환경에서의 `Gestalt` 동작과 Carbon API 호환성 여부: `미확인`
- 4문자가 아닌 문자열(단, `'Version'` 제외)이나 비문자열 인자를 `selector`로 전달했을 때의 구체적 오류 처리 동작: `미확인`

## 관련 함수

- `Screen('Computer?')`, `MacModelName`, `AppleVersion`
