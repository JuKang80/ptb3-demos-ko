# Horita SCT-50 — HoritaTitler가 제어하는 비디오 자막기 개요

시리얼 포트를 통해 `HoritaTitler` 함수로 제어하는 Horita SCT-50 비디오 타이틀러(자막기) 및 호환 하드웨어 개요입니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Open');
HoritaTitler('Write', 'TRIAL 01', 1, 1);
HoritaTitler('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(장치 개요)* | 9행 20열 텍스트·날짜·시간 오버레이 제어는 `HoritaTitler` 하위 명령으로 수행 | — |

## 주의할 점

- 실제 시리얼 연결, 텍스트 출력, 시간·날짜 표시는 모두 `HoritaTitler` 메인 함수와 하위 명령 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Open')](HoritaTitler-Open.md), [HoritaTitler('Write')](HoritaTitler-Write.md), [PsychHardware](PsychHardware.md)</sub>
