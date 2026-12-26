# IsLinux

- **원문 URL**: https://psychtoolbox.org/docs/IsLinux
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, Linux 판별 및 64비트 런타임 선택 옵션)

## 개요

`IsLinux`는 현재 운영체제가 Linux인지 판별해 논리값(`true`/`false`)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/IsLinux.m`)

```matlab
resultFlag = IsLinux([is64=0])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `is64` | 선택 입력 (기본값 `0`) | `1`로 지정하면 운영체제가 Linux이면서 동시에 64비트 런타임 환경일 때만 `true`를 반환합니다. |
| `resultFlag` | 반환 | 조건을 만족하면 `true`, 그렇지 않으면 `false` |

## 활용 참고

- Linux 전용 디스플레이·입력 장치 설정(예: X-Screen 번호, 권한·실시간 스케줄링 처리 등)을 조건부 실행할 때 `IsOSX`, `IsWin`과 함께 사용합니다.

## 관련 함수

- `IsOSX`, `IsWin`, `IsOctave`
