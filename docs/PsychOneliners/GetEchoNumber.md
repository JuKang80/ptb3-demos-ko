# GetEchoNumber

- **원문 URL**: https://psychtoolbox.org/docs/GetEchoNumber
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 온스크린 창 숫자 입력·다중 숫자 열 벡터 반환, `bgColor` 주의사항 및 `GetKbChar` 타임아웃 동작)

## 개요

`GetEchoNumber`는 온스크린 창(`window`)에 안내 문구와 입력 문자를 표시하면서 키보드로 숫자를 입력받아 수치로 변환해 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/GetEchoNumber.m`)

```matlab
number = GetEchoNumber(window, msg, x, y [, textColor][, bgColor][, deviceIndex][, untilTime=inf][, KbCheck args...])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `window` | 입력 | 프롬프트와 입력 내용을 그릴 온스크린 창 핸들 |
| `msg` | 입력 | 입력을 요청하는 안내 문자열 |
| `x`, `y` | 입력 | 안내 문자열 시작 좌표 |
| `textColor` | 선택 입력 | 텍스트 색상 |
| `bgColor` | 선택 입력 | 텍스트 배경색(기본값은 투명; 지정 시 현재 알파 블렌딩 설정의 영향을 받음) |
| `deviceIndex` | 선택 입력 | 입력에 사용할 키보드 장치 인덱스 |
| `untilTime` | 선택 입력 (기본값 `inf`) | 응답 마감 시각. 이 시각까지 `ENTER`를 누르지 않으면 시간 초과로 빈 행렬을 반환합니다. |
| `KbCheck args...` | 선택 입력 | `GetKbChar()`로 전달되는 추가 선택 인자 |
| `number` | 반환 | 입력된 숫자(공백 또는 쉼표로 구분해 여러 숫자를 입력하면 열 벡터로 반환, 제한 시간 내 유효한 숫자가 없으면 빈 행렬 반환) |

## 동작 및 주의사항

- 입력은 `<return>` 또는 `<enter>` 키로 종료되며, 내부적으로 `GetEchoString` 결과를 `str2num`으로 변환하는 것과 같은 역할을 합니다.
- `GetKbChar()`(및 `KbCheck()`)를 사용해 키보드 입력을 처리합니다.
- Delete 또는 Backspace 키로 마지막 입력을 지울 수 있지만, **`bgColor`를 지정하지 않으면 오타가 화면상에서 시각적으로 지워지지 않습니다.**
- **[역주]** 원문 본문에 (1) `"Equivalent to “number = str2num(GetEchoString”."`에서 닫는 괄호와 인자가 누락된 표기(`str2num(GetEchoString(...))`)와 (2) `"a empty 'number'"`(`"an empty 'number'"`의 관사 오타)가 있습니다.

## 관련 함수

- `GetEchoString`, `KbCheck`
