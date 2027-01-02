# EyelinkToolbox — SR-Research EyeLink 시선 추적 툴박스 개요

> 📘 원문 번역본: [EyelinkToolbox — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkToolbox.md)

MATLAB과 Octave 환경에서 Psychtoolbox 그래픽·사운드 기능과 함께 SR-Research EyeLink 아이트래커를 제어하는 통합 툴박스입니다.

## 자주 쓰는 예시

```matlab
Eyelink                       % 사용 가능한 전체 하위 명령 목록 출력
Eyelink('Initialize?')        % 특정 하위 명령 도움말 조회
[ok, dummy] = EyelinkInit(0); % 트래커 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(툴박스 개요)* | 핵심 MEX·M 파일(`EyelinkBasic`), 데모(`EyelinkDemos`), 간편 래퍼(`EyelinkOneLiners`), 변경 이력(`Changes.m`)으로 구성 | — |

## 주의할 점

- 실제 장비와 통신하려면 SR-Research 런타임 라이브러리와 EyeLink Developers Kit를 별도로 설치해야 합니다.
- 처음 익힐 때는 `EyelinkDemos/EyelinkShortDemos`로 기본 구조를 보고, 정교한 실험 설계는 `SR-ResearchDemos` 예제를 참고합니다.
- 학술 논문 작성 시 EyelinkToolbox 논문(Cornelissen, Peters & Palmer, 2002)과 Psychtoolbox 논문을 함께 인용합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkToolbox](https://psychtoolbox.org/docs/EyelinkToolbox) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [EyelinkBasic](EyelinkBasic.md), [EyelinkDemos](EyelinkDemos.md), [EyelinkOneLiners](EyelinkOneLiners.md), [SR-ResearchDemos](SR-ResearchDemos.md)</sub>
