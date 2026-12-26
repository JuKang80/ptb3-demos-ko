# GetEchoString

- **원문 URL**: https://psychtoolbox.org/docs/GetEchoString
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 온스크린 창 문자열 입력 및 에코 표시, `bgColor`와 백스페이스 주의사항, `useKbCheck` 모드 및 타임아웃)

## 개요

`GetEchoString`은 온스크린 창(`window`)에 안내 문구와 참가자가 입력하는 문자를 실시간으로 표시하면서, `<return>` 또는 `<enter>` 키로 종료되는 문자열 입력을 받는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/GetEchoString.m`)

```matlab
[string, terminatorChar] = GetEchoString(window, msg, x, y, [textColor], [bgColor], [useKbCheck=0], [deviceIndex], [untilTime=inf], [KbCheck args...]);
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `window` | 입력 | 안내 문구와 입력 문자를 그릴 온스크린 창 핸들 |
| `msg` | 입력 | 입력을 유도하기 위해 화면에 표시할 프롬프트 문자열 |
| `x`, `y` | 입력 | 프롬프트 문자열을 그리기 시작할 좌표 |
| `textColor` | 선택 입력 | 텍스트를 그릴 색상 |
| `bgColor` | 선택 입력 | 텍스트 배경색. 기본값은 투명이며, 비어 있지 않은 색상을 지정하면 해당 배경색이 적용됩니다(현재 알파 블렌딩 설정의 영향을 받음). |
| `useKbCheck` | 선택 입력 (기본값 `0`) | `1`이면 `KbCheck`(`GetKbChar`) 기반으로 키 입력을 받고, `0`이면 `GetChar`를 사용합니다. |
| `deviceIndex` | 선택 입력 | `useKbCheck == 1`일 때 입력을 받을 특정 키보드 장치 인덱스 |
| `untilTime` | 선택 입력 (기본값 `inf`) | `useKbCheck == 1`일 때 응답 마감 시각. 이 시각까지 `ENTER`를 누르지 않으면 시간 초과로 빈 `string`을 반환합니다. |
| `KbCheck args...` | 선택 입력 | `useKbCheck == 1`일 때 `GetKbChar()`로 전달되는 추가 선택 인자 |
| `string` | 반환 | 참가자가 입력한 문자열(시간 초과 시 빈 문자열) |
| `terminatorChar` | 반환 | 입력을 종료시킨 문자 |

## 동작 및 주의사항

- **백스페이스/삭제 키 표시 주의**: Delete 또는 Backspace 키로 마지막 입력 문자를 지울 수 있으나, **`bgColor`를 지정하지 않으면(투명 배경) 화면상에서 잘못 입력된 글자가 시각적으로 지워지지 않습니다.** 화면에 깔끔하게 지워 보이게 하려면 배경색과 일치하는 `bgColor`를 반드시 지정하세요.
- **`useKbCheck == 1` 모드 장단점**:
  - 장점: Windows Vista/Windows 7 등 `GetChar`가 실패할 수 있는 환경에서도 안정적으로 동작합니다.
  - 제한: 표준 영숫자(알파벳, 숫자 및 일부 특수기호)로 제한되며 모든 문자를 처리할 수 없고 비-미국(non-US) 키보드 배열에서는 정상 동작하지 않습니다.
- **[역주]** 원문 본문에 `"a empty 'string'"`(`"an empty 'string'"`의 관사 오타) 및 구 OS 언급(`MS-Vista`, `Windows-7`)이 포함되어 있습니다.

## 관련 함수

- `GetEchoNumber`, `GetChar`, `KbCheck`
