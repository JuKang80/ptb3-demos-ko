# Screen('Screens')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Screens
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('Screens')` 문서 전체 요약·재구성 (사용 가능한 화면 번호 배열 반환, 캐시 갱신 조건, Linux X11·Microsoft Windows·OSX/macOS별 매핑 규칙 및 `physicalDisplays` 플래그). 단, `physicalDisplays` 생략 시 명시적 수치 기본값과 Windows 단일 모니터 구성 동작, `See also` 항목은 원문 미기재(`미확인`).

## 개요

`Screen('Screens')`는 현재 사용 가능한 논리(logical) 또는 물리(physical) 디스플레이에 대응하는 화면 번호 배열 `screenNumbers`를 반환합니다.

```matlab
screenNumbers=Screen('Screens' [, physicalDisplays]);
```

## 디스플레이 목록 갱신(캐싱) 주의사항

- 보고되는 화면 목록은 애플리케이션 시작 후 또는 `'clear all'` 실행 후 `Screen()`을 **처음 호출할 때 한 번만** 갱신됩니다.
- 모니터를 다시 연결(replug)하거나 디스플레이를 활성화/비활성화(`en-/disable`)한 경우에는 `'clear all'`을 실행해야 사용 가능한 디스플레이를 다시 탐지합니다.
- 이 캐싱 설계는 효율성을 높여 더 나은 실시간 동작(realtime behaviour)을 얻기 위한 것입니다.

## 운영체제별 `screenNumbers` 매핑 규칙

### Linux (X11 X-Server)

- 원문 그대로 `screenNumber 0 - n`이 X-Screen `0`~`n`에 대응합니다(`"screenNumber 0 - n correspond to X-Screens 0 - n"`).
  - **[역주]** 원문에서 단수 명사 `"screenNumber"` 뒤에 복수 동사 `"correspond"`가 이어져 수 일치가 맞지 않습니다(문맥상 `"screenNumbers 0 - n"`).
- 하나의 X-Screen에 여러 물리 디스플레이가 배정될 수 있으므로 기본 상태에서는 물리 디스플레이와 1:1로 매핑되지 않습니다. 예를 들어 기본적으로 모든 디스플레이가 X-Screen `0`에 배정되므로, 다중 디스플레이 환경에서도 `0` 하나만 보고될 수 있습니다.
- 필요에 맞는 매핑을 구성하려면 Psychtoolbox 설정 스크립트 `XOrgConfCreator`를 사용합니다.

### Microsoft Windows (다중 디스플레이 구성)

- 원문 그대로 `Screen 0`은 항상 Windows 데스크톱에 배정된 처음 두 모니터를 가리키며, `Screens 1`~`n`은 Windows 디스플레이 모니터 `1`~`n`에 대응합니다(`"Screens 1 to n are corresponding to windows display monitors 1 to n"`).
  - **[역주]** 원문에 고유명사 `"Windows"`가 소문자 `"windows"`로 표기되어 있으며, `"are corresponding to"`는 `"correspond to"`가 자연스럽습니다.
- 특정 모니터 한 대에만 **온스크린 창**을 열거나, 개별 디스플레이 속성(프레임 레이트, 크기, 색 깊이, 감마 테이블 등)을 조회·설정하려면 화면 번호 `1`~`n`을 사용합니다.
- 처음 두 모니터로 구성된 듀얼 디스플레이 환경에서 스테레오 출력용 창을 열 때는 화면 번호 `0`을 사용합니다.

### OSX / macOS (`physicalDisplays` 옵션 포함)

- 화면 번호 `0`~`n`은 논리 디스플레이 `0`~`n`에 대응합니다.
  - **[역주]** 원문에서 앞부분은 구 명칭 `"OSX"`, 뒷부분의 결함 경고 문장에서는 `"macOS"`를 혼용해 표기했습니다.
- 선택 인자 `physicalDisplays`를 `1`로 설정해 호출하면 기본값인 논리 디스플레이 목록 대신 **물리 디스플레이** 목록을 열거합니다.
  - 예를 들어 미러(mirror) 모드나 클론(clone) 모드에서는 미러링된 모든 물리 디스플레이가 하나의 논리 디스플레이로 묶여 보고되므로 논리 목록과 물리 목록이 달라질 수 있습니다.
  - 이 옵션은 미러 모드에서도 개별 물리 디스플레이마다 감마 테이블(gamma tables) 등을 설정해야 할 때 주로 유용합니다.
- **macOS 결함 주의**: 일부 사용자 보고에 따르면 현재 macOS 버전에서는 Apple의 운영체제 결함으로 인해 실제 물리 디스플레이 목록 보고 기능이 정상 동작하지 않을 수 있으며, 미러 모드에서도 논리 디스플레이와 물리 디스플레이 목록이 동일하게 반환될 수 있습니다.

## 원문 미확인 사항

- `physicalDisplays` 생략 시 명시적 숫자 기본값(문맥상 논리 디스플레이 반환이나 원문에 숫자 미기재): `미확인`
- Linux(Wayland 환경 포함) 및 Microsoft Windows에서 `physicalDisplays` 인자를 전달했을 때의 동작: `미확인`
- Microsoft Windows 단일 모니터 환경에서의 `screenNumbers` 반환값(원문은 다중 디스플레이 구성만 기술): `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen`, `XOrgConfCreator` 언급)
