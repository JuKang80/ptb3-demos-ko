# PsychDefaultSetup

- **원문 URL**: https://psychtoolbox.org/docs/PsychDefaultSetup
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, `featureLevel` 0·1·2 단계별 자동 설정 내용 및 색상 범위·정밀도 주의사항)

## 개요

`PsychDefaultSetup`은 Psychtoolbox 실험 스크립트 맨 앞에서 반복적으로 작성하던 기본 초기화(boilerplate) 작업을 지정한 수준(`featureLevel`)에 따라 한 번에 수행해 주는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/PsychDefaultSetup.m`)

```matlab
PsychDefaultSetup(featureLevel)
```

## `featureLevel` 단계별 수행 내용

상위 `featureLevel`은 하위 단계의 모든 설정을 누적 포함합니다(예: `featureLevel = 2`는 `0`과 `1`의 동작을 모두 포함하고 추가 설정을 적용). 스크립트 최상단에서 호출해야 이후 실행되는 모든 Psychtoolbox 명령에 설정이 반영됩니다.

| `featureLevel` | 수행되는 설정 | 설명 |
|---|---|---|
| `0` | `AssertOpenGL` | OpenGL 기반 `Screen()` MEX 파일이 올바르게 설치·동작하는지 확인합니다. |
| `1` | `0` 단계 + `KbName('UnifyKeyNames')` | 운영체제(macOS·Windows·Linux) 간 키 코드와 키 이름 매핑을 일관되게 통일합니다. |
| `2` | `1` 단계 + `PsychImaging('OpenWindow', ...)` 호출 직후 `Screen('ColorRange', window, 1, [], 1)` 자동 적용 | 기본 색상 값 범위를 기존의 `0`–`255` 정수 범위에서 `0.0`–`1.0` 정규화 부동소수점 범위로 전환합니다. 이를 통해 표준 8비트 디스플레이와 고정밀 16비트 디스플레이 등 서로 다른 출력 장치에서 색상 지정 방식을 통일할 수 있습니다. |

## 주의사항

- `featureLevel = 2`는 **색상 값의 표현 범위(`0.0`–`1.0`)만 바꿀 뿐, 색상 정밀도 자체를 높여 주지 않습니다.**
- 별도로 `PsychImaging()` 명령을 통해 비클램핑(unclamped) 색상 처리나 부동소수점 정밀도 프레임버퍼를 요청하지 않으면, 색상 값은 여전히 `0`–`1` 범위로 클램핑되며 256단계(8비트 해상도)로 표현됩니다.
- **[역주]** `featureLevel = 2`의 정규화 색상 범위 자동 적용은 `PsychImaging('OpenWindow', ...)`로 온스크린 창을 열 때 자동으로 동작합니다. `Screen('OpenWindow', ...)`를 직접 사용할 때는 `WhiteIndex`/`BlackIndex` 반환값과 색상 범위 일치 여부를 확인하는 것이 안전합니다.

## 관련 함수

- `AssertOpenGL`, `KbName`, `PsychImaging`, `Screen('ColorRange')`, `Screen('OpenWindow')`
