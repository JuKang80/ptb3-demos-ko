# EyelinkOneLiners — EyelinkToolbox 간편 래퍼 함수 폴더

> 📘 원문 번역본: [EyelinkOneLiners — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkOneLiners.md)

초기화(`EyelinkInit`), 파일 전송(`EyelinkTransferFileHelper`), 정리(`EyelinkCleanupHelper`) 등 EyeLink 작업을 단순화하는 편의 래퍼 함수를 모아 둔 폴더입니다.

## 자주 쓰는 예시

```matlab
help EyelinkOneLiners
[ok, dummy] = EyelinkInit(0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | `EyelinkInit`, `EyelinkTransferFileHelper`, `EyelinkCleanupHelper` 등 간편 도우미 함수 모음 | — |

## 주의할 점

- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkOneLiners/`입니다.
- 저수준 `Eyelink(...)` MEX 호출을 매번 조합하는 대신 일상적인 초기화·전송·종료 절차를 줄여 줍니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkOneLiners](https://psychtoolbox.org/docs/EyelinkOneLiners) · 확인: 2026-12-23 · 관련: [EyelinkToolbox](EyelinkToolbox.md), [EyelinkInit](EyelinkInit.md), [EyelinkTransferFileHelper](EyelinkTransferFileHelper.md), [EyelinkCleanupHelper](EyelinkCleanupHelper.md), [SR-ResearchDemos](SR-ResearchDemos.md)</sub>
