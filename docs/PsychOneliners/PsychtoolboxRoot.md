# PsychtoolboxRoot

- **원문 URL**: https://psychtoolbox.org/docs/PsychtoolboxRoot
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 설치 경로 반환 동작 및 원문 오타 역주)

## 개요

`PsychtoolboxRoot`는 Psychtoolbox 설치 폴더 이름이 변경된 경우에도 현재 설치된 Psychtoolbox 루트 폴더의 경로를 안정적으로 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/PsychtoolboxRoot.m`)

```matlab
path = PsychtoolboxRoot
```

## 반환값 및 활용

- 현재 MATLAB/Octave 경로에 등록된 Psychtoolbox 최상위 폴더 경로 문자열을 반환합니다.
- 공식 데모 이미지·사운드·폰트·셰이더 등 Psychtoolbox 내부 리소스 경로를 OS 독립적으로 조합할 때(예: `fullfile(PsychtoolboxRoot, 'PsychDemos', ...)`) 자주 사용합니다.
- **[역주]** 원문 하단의 `Also see` 항목에 `"matlaboot, DiskRoot, [and maybe DesktopFolder]."`로 적혀 있는데, `"matlaboot"`는 MATLAB 내장 함수 `matlabroot`의 오타이며 `"[and maybe DesktopFolder]"`는 작성 당시 미확정 메모가 그대로 남은 것입니다.

## 관련 함수

- `PsychtoolboxVersion`, `PsychDefaultSetup`
