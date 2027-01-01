# PsychtoolboxRoot — 현재 설치된 Psychtoolbox 루트 폴더 경로 조회

> 📘 원문 번역본: [PsychtoolboxRoot — 원문 충실 번역](../../docs-full-ko/PsychOneliners/PsychtoolboxRoot.md)

Psychtoolbox 설치 폴더 이름이 변경된 환경에서도 현재 MATLAB/Octave 경로에 등록된 Psychtoolbox 최상위 폴더 경로를 반환합니다.

## 자주 쓰는 예시

```matlab
ptbRoot = PsychtoolboxRoot;
demoDir = fullfile(ptbRoot, 'PsychDemos');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 Psychtoolbox 최상위 설치 경로 문자열 반환 | — |

## 주의할 점

- 데모 이미지·사운드·폰트·셰이더 등 Psychtoolbox 내부 리소스 경로를 OS 독립적으로 조합할 때 `fullfile(PsychtoolboxRoot, ...)` 형태로 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychtoolboxRoot](https://psychtoolbox.org/docs/PsychtoolboxRoot) · 확인: 2026-12-26 · 관련: [PsychtoolboxVersion](../PsychBasic/PsychtoolboxVersion.md), [PsychDefaultSetup](PsychDefaultSetup.md)</sub>
