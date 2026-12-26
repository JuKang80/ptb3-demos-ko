# IsOSX

- **원문 URL**: https://psychtoolbox.org/docs/IsOSX
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, macOS 판별 및 64비트 런타임 선택 옵션)

## 개요

`IsOSX`는 현재 운영체제가 macOS인지 판별해 논리값(`true`/`false`)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/IsOSX.m`)

```matlab
resultFlag = IsOSX([is64=0])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `is64` | 선택 입력 (기본값 `0`) | `1`로 지정하면 운영체제가 macOS이면서 동시에 64비트 런타임 환경일 때만 `true`를 반환합니다. |
| `resultFlag` | 반환 | 조건을 만족하면 `true`, 그렇지 않으면 `false` |

## 활용 참고

- 운영체제별로 키보드 장치 처리, 글꼴 이름, 파일 경로 또는 하드웨어 드라이버 분기를 작성할 때 `IsWin`, `IsLinux`와 함께 사용합니다.

## 관련 함수

- `IsWin`, `IsLinux`, `IsOctave`
