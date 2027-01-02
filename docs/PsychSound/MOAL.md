# MOAL — MATLAB용 OpenAL 래퍼 툴박스 개요

> 📘 원문 번역본: [MOAL — 원문 충실 번역](../../docs-full-ko/PsychSound/MOAL.md)

C 언어 방식 그대로 모든 OpenAL 사운드 명령을 MATLAB에서 호출할 수 있게 해 주는 M-파일 래퍼와 MEX 인터페이스(`moalcore`) 툴박스 폴더입니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL; % MOAL 초기화 및 OpenAL 상수 로드
moaldemo;               % MOAL 사용법 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 폴더 개요)* | 직접 호출하는 함수가 아니며 `core/`(`moalcore`, `oalconst.mat`), `wrap/*`, `source/`, `moaldemo.m`으로 구성 | — |

## 주의할 점

- 스크립트에서 MOAL의 OpenAL 함수를 호출하기 전에는 반드시 `InitializeMatlabOpenAL`을 먼저 실행해야 합니다.
- 툴박스를 소스에서 완전히 재생성하려면 `autocode(1,[],1)` → `!make` → `oalconst` 순서로 실행해 래퍼 M-파일, MEX 인터페이스, 상수 파일(`oalconst.mat`)을 빌드합니다.

---
<sub>출처: [psychtoolbox.org/docs/MOAL](https://psychtoolbox.org/docs/MOAL) · 확인: 2026-12-24 · 관련: [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md), [moalcore](moalcore.md), [OpenAL](OpenAL.md), [PsychSound](PsychSound.md)</sub>
