# DoNothing

- **원문 URL**: https://psychtoolbox.org/docs/DoNothing
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `DoNothing` 문서 전체 요약·재구성 (호출 문법, MEX 함수 호출 오버헤드 측정용 더미 루틴 역할, 입력 인자 무시 및 출력 인자별 빈 행렬 반환 동작, 공식 소스 경로). 단, 입출력 인자 개수 상한, 출력 인자 생략 시 동작, 반환 빈 행렬의 자료형·크기 및 운영체제·GNU Octave 지원 여부는 원문 미기재(`미확인`).

## 개요

`DoNothing`은 MATLAB에서 **MEX 함수를 호출할 때 발생하는 오버헤드(overhead)**를 측정하기 위해 제공되는 더미(dummy) MEX 루틴입니다. (공식 경로: `Psychtoolbox/PsychBasic/DoNothing.m`)

```matlab
[empty1, ...] = DoNothing([arg1], [...])
```

- **[역주]** 원문 상단에는 `function [empty1,etc]=DoNothing([arg1],[etc])`처럼 MATLAB 함수 정의 키워드 `function`이 포함된 형식으로 기재되어 있습니다. 실제 스크립트나 명령 창에서 호출할 때는 `function` 없이 `[empty1, ...] = DoNothing(...)` 형태로 호출합니다.

## 동작 방식

- 전달된 모든 **입력 인자**는 무시됩니다.
- 호출 시 명시적으로 지정한 **각 출력 인자**마다 빈 행렬(empty matrix)을 반환합니다.

| 구분 | 설명 |
|---|---|
| 입력 인자 (`arg1`, ...) | 선택 사항. 전달하더라도 모두 무시됨 |
| 출력 인자 (`empty1`, ...) | 선택 사항. 명시적으로 요청한 출력 인자마다 빈 행렬을 반환 |

- **[역주]** 원문은 `"measure Matlab's overhead in calling MEX functions"`처럼 MATLAB 기준으로만 설명하며, GNU Octave 환경에서의 지원 여부나 벤치마크 사용 예시는 별도로 제공하지 않습니다(`미확인`).

## 원문 미확인 사항

- 허용되는 입력 인자 및 출력 인자의 최대 개수와 출력 인자를 하나도 지정하지 않았을 때(`ans` 반환 여부 포함)의 세부 동작: `미확인`
- 반환되는 빈 행렬의 정확한 자료형과 차원(예: `0x0 double` 여부): `미확인`
- macOS·Windows·Linux 각 운영체제 및 GNU Octave에서의 컴파일·지원 여부: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
