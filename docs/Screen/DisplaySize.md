# Screen('DisplaySize')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DisplaySize
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('DisplaySize')` 문서 전체 요약·재구성 (디스플레이 물리 크기 mm 단위 조회, macOS의 EDID 미제공 시 추정 공식, Windows·Linux의 EDID 미제공 동작, 조회 실패 시 `0` 반환 및 정확도 경고). 단, 창 핸들 전달 지원 여부, 다중 모니터 통합 화면 반환 기준, 반환값 숫자 형식(정수/부동소수점), `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('DisplaySize')`는 지정한 화면 번호(`ScreenNumber`)에 연결된 출력 디스플레이 장치의 물리적 너비(`width`)와 높이(`height`)를 **밀리미터(mm)** 단위로 반환합니다. 반환값은 디스플레이 장치가 운영체제에 직접 보고한 값을 기준으로 합니다.

```matlab
[width, height]=Screen('DisplaySize', ScreenNumber);
```

- **[역주]** 다른 다수 `Screen` 하위 명령 문서가 소문자로 시작하는 `screenNumber`를 쓰는 것과 달리, 이 문서는 시그니처와 본문 모두 대문자로 시작하는 `ScreenNumber`로 표기합니다.

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `ScreenNumber` | (필수) | 물리적 크기를 조회할 출력 디스플레이의 화면 번호 |
| `width`, `height` | — | 디스플레이의 물리적 너비와 높이(mm 단위). 운영체제에서 크기를 조회할 수 없으면 둘 다 `0`을 반환 |

## 운영체제별 EDID 처리 동작

- **MacOS-X / OS-X**: 디스플레이 장치의 **EDID(Extended Display Identification Data)** 정보를 얻을 수 없는 경우, OS-X는 장치의 픽셀 너비·높이에 **`2.835 pixels/mm`** 또는 **`72 DPI`** 해상도를 가정해 물리 크기를 추정합니다. 원문은 이 가정이 EDID 지원 이전 세대 디스플레이에 대해 합리적인 추정치라고 설명합니다.
  - **[역주]** 원문에서 같은 운영체제를 한 문장 안에서 구 명칭 `"MacOS-X"`와 `"OS-X"`로 혼용해 표기했습니다(현재 명칭은 macOS).
- **M$-Windows 및 GNU/Linux**: 원문 그대로 EDID 데이터가 없을 때의 동작은 알려져 있지 않습니다(`"On M$-Windows and GNU/Linux, the behaviour in case of missing EDID data is unknown."`).
  - **[역주]** 원문에서 Microsoft Windows를 비격식 약어 `"M$-Windows"`로 표기했으며, 영국식 철자 `"behaviour"`가 쓰였습니다.
- **조회 실패 시 반환값**: 운영체제로부터 물리적 디스플레이 크기를 조회할 수 없으면 `width`와 `height` 모두 **`0`**을 반환합니다.

## 정확도 및 사용 시 주의사항

- 원문은 반환된 정보를 **매우 신중하게(with great caution)** 다룰 것을 강조합니다.
- 일반 모니터나 비디오 프로젝터(원문 표기: `video beamers`)가 보고하는 EDID 데이터가 실제로 얼마나 정확한지는 불분명하므로, 반환값이 상당히 부정확하거나 오해를 불러일으킬 수 있습니다.
  - **[역주]** 원문의 `"video beamers"`는 주로 유럽권 영어에서 비디오 프로젝터(video projector)를 가리키는 표현입니다.

## 원문 미확인 사항

- `ScreenNumber` 대신 창 핸들(`windowPtr`)을 전달했을 때의 지원 여부: `미확인`
- 여러 물리 모니터가 하나의 논리 화면(예: Linux 단일 X-Screen, Windows `Screen 0`)에 묶인 경우 반환되는 물리 크기 기준: `미확인`
- 반환값 `width`, `height`가 정수 반올림 값인지 부동소수점 값인지 여부: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
