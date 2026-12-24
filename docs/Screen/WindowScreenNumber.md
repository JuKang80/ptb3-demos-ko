# Screen('WindowScreenNumber')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-WindowScreenNumber
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('WindowScreenNumber')` 문서 전체 요약·재구성 (지정한 창이 표시되는 화면 번호 조회 및 오프스크린 창의 `-1` 반환 규칙). 단, **텍스처**·유효하지 않은 핸들 전달 시 동작, 멀티모니터 spanning 창에서의 반환 기준 및 공식 `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('WindowScreenNumber')`는 지정한 창(`windowPtr`)이 표시되는 화면의 번호(`screenNumber`)를 반환합니다.

```matlab
screenNumber=Screen('WindowScreenNumber', windowPtr);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 화면 번호를 조회할 대상 창 핸들 |
| `screenNumber` | — | 해당 창이 표시되는 화면의 번호. 대상이 오프스크린 창(offscreen window)이면 `-1`을 반환 |

## 동작 요약

- **온스크린 창**: 창이 열려 있는 디스플레이 화면의 `screenNumber`를 반환합니다.
- **오프스크린 창**: 대상 `windowPtr`가 오프스크린 창인 경우 `-1`을 반환합니다.

## 원문 미확인 사항

- `windowPtr`에 **텍스처** 핸들, 프록시 창 핸들, 또는 이미 닫히거나 유효하지 않은 핸들을 전달했을 때의 반환값 및 오류 발생 여부: `미확인`
- 여러 모니터에 걸쳐 생성된 **온스크린 창**에서 어떤 화면 번호를 반환하는지에 대한 기준: `미확인`
- 반환된 `screenNumber`와 `Screen('Screens')` 반환 번호 체계 간의 명시적 관계 설명: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
