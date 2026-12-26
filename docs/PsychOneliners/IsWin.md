# IsWin

- **원문 URL**: https://psychtoolbox.org/docs/IsWin
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, Windows 판별 및 64비트 런타임 선택 옵션)

## 개요

`IsWin`은 현재 운영체제가 Windows인지 판별해 논리값(`true`/`false`)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/IsWin.m`)

```matlab
resultFlag = IsWin([is64=0])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `is64` | 선택 입력 (기본값 `0`) | `1`로 지정하면 운영체제가 Windows이면서 동시에 64비트 런타임 환경일 때만 `true`를 반환합니다. |
| `resultFlag` | 반환 | 조건을 만족하면 `true`, 그렇지 않으면 `false` |

## 참고

- **[역주]** 원문 첫 문장은 `"Return true if the operating system is Windows."`로 기재되어 있으며(`IsOSX`/`IsLinux`의 `"Returns true..."`와 동사 수 일치 차이), 실제 의미는 동일합니다.

## 관련 함수

- `IsOSX`, `IsLinux`, `IsOctave`
