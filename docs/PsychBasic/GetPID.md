# GetPID

- **원문 URL**: https://psychtoolbox.org/docs/GetPID
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetPID` 문서 전체 요약·재구성 (호출 문법, MATLAB 프로세스 ID 반환 기능, POSIX `getpid` 호출 명시, 공식 소스 경로). 단, 운영체제별 지원 범위(Windows 구현 여부 포함), GNU Octave 동작, 반환 자료형 및 입력 인자 처리 방식은 원문 미기재(`미확인`).

## 개요

`GetPID`는 현재 실행 중인 MATLAB 프로세스의 **프로세스 ID(PID)**를 반환하는 함수입니다. 내부적으로 POSIX 함수 `"getpid"`를 호출합니다. (공식 경로: `Psychtoolbox/PsychBasic/GetPID.m`)

```matlab
pid = GetPID
```

## 반환값

| 반환값 | 설명 |
|---|---|
| `pid` | 현재 MATLAB 프로세스의 프로세스 ID |

- **[역주]** 원문은 `"the MATLAB process"`와 POSIX `"getpid"` 호출만 짧게 기술하고 있습니다. GNU Octave 환경에서의 프로세스 ID 반환 여부나 Windows 등 비-POSIX 환경에서의 지원·구현 방식은 이 페이지에 명시되어 있지 않습니다(`미확인`).

## 원문 미확인 사항

- macOS·Linux·Windows 등 운영체제별 지원 여부 및 Windows에서의 내부 구현 방식(원문은 POSIX `getpid` 호출만 기재): `미확인`
- GNU Octave 환경에서의 동작 여부 및 `pid`의 정확한 반환 자료형(`double`, `int32` 등): `미확인`
- 입력 인자 전달 시 처리 방식 및 오류 반환 조건: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
