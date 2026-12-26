# BlackIndex

- **원문 URL**: https://psychtoolbox.org/docs/BlackIndex
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 검은색 CLUT 인덱스 반환, 사용 예시 및 구형 색 깊이·CLUT 관례 설명)

## 개요

`BlackIndex`는 현재 화면 색 깊이(screen depth)의 표준 색상 룩업 테이블(CLUT)을 가정했을 때 **검은색**을 만들어 내는 색상 값(CLUT 인덱스)을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/BlackIndex.m`)

```matlab
color = BlackIndex(windowPtrOrScreenNumber)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `windowPtrOrScreenNumber` | 입력 | 화면 번호(`screenNumber`) 또는 온스크린 창 핸들(`windowPtr`) |
| `color` | 반환 | 해당 화면 또는 온스크린 창에서 검은색을 나타내는 값(일반적인 현대 환경에서는 `0`) |

## 사용 예시 및 배경 설명

```matlab
black = BlackIndex(w);
Screen('FillRect', w, black);
```

- 원문 설명에 따르면, 구형 Macintosh OS의 1–8비트 인덱스 색상 모드에서는 CLUT의 첫 번째 항목이 흰색이고 마지막 항목이 검은색인 반면, 16비트·32비트 모드에서는 검은색에서 흰색 순으로 배열됩니다. 또한 `Screen('SetClut')`으로 비디오 드라이버에 직접 CLUT을 설정하면 OS 기본 관례를 덮어쓸 수 있다고 설명합니다.
- **[역주]** (1) 원문 예시의 `Screen(w, 'FillRect', black);`는 구버전 인자 순서이며, 현대 PTB-3에서는 `Screen('FillRect', w, black);`가 표준입니다. (2) 1–8비트 Macintosh CLUT과 `Screen('SetClut')`에 관한 문단은 구 PTB-2 / 클래식 Mac 시절의 배경 설명이며, 현대 PTB-3에서는 `0`–`255` 또는 `PsychDefaultSetup(2)` 기준 `0.0`–`1.0` 색상 범위를 주로 사용합니다.

## 관련 함수

- `WhiteIndex`, `GrayIndex`, `PsychDefaultSetup`, `Screen('OpenWindow')`
