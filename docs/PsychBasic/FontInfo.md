# FontInfo

- **원문 URL**: https://psychtoolbox.org/docs/FontInfo
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `FontInfo` 문서 전체 요약·재구성 (호출 시그니처 3종, OS X 전용 지원 및 타 플랫폼 미지원, `Screen('DrawText')`·`Screen('TextFont')`와의 연계, 메트릭 하위 구조체 생략 가능성, 폰트 번호 하드코딩 금지 권고). 단, `FontInfo('Fonts')` 반환 구조체 배열의 전체 필드 목록, `versionInfo` 형식 및 최신 macOS(Apple Silicon 포함) 지원 여부는 원문 미기재(`미확인`).

## 개요

`FontInfo`는 컴퓨터에 설치된 텍스트 폰트(text font) 정보를 조회하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/FontInfo.m`)

```matlab
numFonts = FontInfo('NumFonts');          % 설치된 폰트 개수 반환
fontInfoStructArray = FontInfo('Fonts');  % 폰트 정보 구조체 배열 반환
versionInfo = FontInfo('Version');        % Fonts 명령의 버전 정보 반환
```

- **[역주]** 원문 세 번째 호출 예시 주석에 `"Return version info for Fonts command"`라고 적혀 있으나, 실제 함수명은 `FontInfo`입니다.

## 플랫폼 지원

| 플랫폼 | 지원 여부 | 비고 |
|---|---|---|
| OS X | 지원 | 설치된 텍스트 폰트 정보 조회 가능 |
| OS 9, Windows, Linux | **미지원** | 원문 그대로 `OS-9, Windows and Linux`에서는 `FontInfo`가 존재하지 않음 |

- **[역주]** 원문 섹션 구분선 제목은 `"OS X"`, `"OS 9, WINDOWS, Linux"`로 표기되었으나 바로 아래 문장에서는 `"OS-9, Windows and Linux"`로 표기가 혼용되어 있습니다.

## 사용법 및 주의사항

- **폰트 선택 연계**: `Screen('DrawText')`와 함께 사용해 요구 조건에 맞는 화면 폰트를 선택할 수 있습니다.
- **일부 필드 누락 가능성**: `FontInfo('Fonts')`가 반환하는 구조체는 폰트 파일 자체가 어떤 정보를 제공하는지에 따라 일부 필드가 비어 있거나 생략될 수 있습니다. 특히 `verticalMetrics`와 `horizontalMetrics` 하위 구조체는 비어 있는 경우가 많습니다.
- **폰트 번호 하드코딩 금지**: 특정 폰트에 할당된 폰트 번호는 컴퓨터를 재시작하거나 설치된 폰트가 변경되면 바뀔 수 있습니다. 따라서 스크립트에 원문 그대로 폰트 번호를 직접 코딩(`"code font  numbers"`)하지 말고 **폰트 이름(font name)** 으로 지정해야 합니다.
  - 폰트 이름을 `Screen('TextFont')`에 직접 전달하거나,
  - `FontInfo`가 반환한 테이블에서 조건(폰트 이름 포함)에 맞는 폰트의 번호를 찾아 사용합니다.
- **[역주]** 원문 본문 `"should not code font  numbers into your scripts"`에 공백이 두 번 연속 입력되어 있습니다.

## 원문 미확인 사항

- `FontInfo('Fonts')`가 반환하는 구조체 배열의 전체 필드명과 자료형(`verticalMetrics`, `horizontalMetrics` 외 이름·번호·스타일 등): `미확인`
- `FontInfo('Version')` 반환값 `versionInfo`의 자료형 및 포함 필드: `미확인`
- 명령 문자열(`'NumFonts'`, `'Fonts'`, `'Version'`)의 대소문자 구분 여부 및 최신 macOS(Apple Silicon 포함)에서의 동작 상태: `미확인`

## 관련 함수

- `Screen`, `Screen('TextFont')`
