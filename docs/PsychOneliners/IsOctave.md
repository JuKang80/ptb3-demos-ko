# IsOctave

- **원문 URL**: https://psychtoolbox.org/docs/IsOctave
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법 및 GNU/Octave 실행 환경 판별 역할)

## 개요

`IsOctave`는 현재 스크립트가 MathWorks MATLAB이 아닌 GNU/Octave 환경에서 실행 중인지 판별해 논리값(`true`/`false`)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/IsOctave.m`)

```matlab
resultFlag = IsOctave
```

## 반환값 및 활용

- GNU/Octave 환경이면 `true`, MATLAB 환경이면 `false`를 반환합니다.
- MATLAB과 GNU/Octave 사이에 함수 문법이나 패키지 동작 차이가 있을 때(예: 난수 초기화, 파일 입출력, GUI/오디오 호환 분기) 호환 코드를 분기하는 데 사용합니다.

## 관련 함수

- `IsOSX`, `IsWin`, `IsLinux`
