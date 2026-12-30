# PsychtoolboxDate — 설치된 PTB 릴리스 날짜 문자열 조회

> 📘 원문 번역본: [PsychtoolboxDate — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychtoolboxDate.md)

현재 설치된 Psychtoolbox의 릴리스 날짜를 영문 날짜 문자열(예: `'1 August 1998'`)로 반환합니다. 반환된 문자열은 MATLAB `datenum`에 전달해 날짜 일련번호로 변환할 수 있습니다.

## 자주 쓰는 예시

```matlab
releaseDate = PsychtoolboxDate;                 % PTB 릴리스 날짜 문자열 조회
serialDate = datenum(releaseDate);              % 날짜 일련번호로 변환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 설치된 Psychtoolbox의 릴리스 날짜 문자열 반환 | — |

## 주의할 점

- 반환된 영문 날짜 문자열은 MATLAB의 `datenum` 함수에 그대로 전달해 날짜 수치로 변환할 수 있습니다.
- 버전 번호(major·minor·patch)·배포 유형(`Flavor`)·리비전 등 상세 정보가 필요하면 `PsychtoolboxVersion`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychtoolboxDate](https://psychtoolbox.org/docs/PsychtoolboxDate) · 확인: 2026-12-26 · 관련: [PsychtoolboxVersion](PsychtoolboxVersion.md)</sub>
