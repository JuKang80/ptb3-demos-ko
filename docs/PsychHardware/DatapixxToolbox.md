# DatapixxToolbox — VPixx DATAPixx 하드웨어 툴박스 개요

> 📘 원문 번역본: [DatapixxToolbox — 원문 충실 번역](../../docs-full-ko/PsychHardware/DatapixxToolbox.md)

VPixx Technologies의 DATAPixx 시각과학용 데이터 수집·그래픽 하드웨어를 MATLAB/Octave에서 제어하는 툴박스 개요입니다.

## 자주 쓰는 예시

```matlab
Datapixx                         % 사용 가능한 전체 하위 명령 목록 출력
Datapixx SetDacSchedule?         % 특정 하위 명령 상세 도움말 조회
help DatapixxToolbox             % 툴박스 개요 및 데모 안내 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 개별 함수가 아니라 DATAPixx 툴박스 구성과 하드웨어 사양 안내 문서입니다 | — |

## 주의할 점

- 주요 하드웨어 사양: DVI 입력과 동기화된 16비트 VGA 출력 2개, 16비트 ADC 16채널(최대 200kHz), 16비트 DAC 4채널(최대 1MHz), 스테레오 오디오 입출력(최대 96kHz), 타임태그 TTL 입출력 각 24개, 모든 입출력의 비디오 주사(refresh) 마이크로초 정밀 동기화.
- 기본 기능은 `Datapixx` MEX 파일 하나에 구현되어 있으며, 예제 스크립트는 `DatapixxDemos` 폴더에 포함되어 있습니다.
- Linux에서 일반 사용자 권한으로 사용하려면 권한 규칙 파일(`60-vpixx-permissions.rules`)을 `/etc/udev/rules.d/`에 한 번 복사합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxToolbox](https://psychtoolbox.org/docs/DatapixxToolbox) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [DatapixxBasic](DatapixxBasic.md), [DatapixxInfo](DatapixxInfo.md), [PsychDataPixx](PsychDataPixx.md)</sub>
