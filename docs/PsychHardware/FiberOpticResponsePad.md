# FiberOpticResponsePad — fORP 구형 광섬유 반응 패드 개요

`FORP` 폴더가 지원하는 구형 Current Designs 광섬유 반응 패드(fORP) 장치를 가리키는 PsychHardware 항목입니다.

## 자주 쓰는 예시

```matlab
help FORP
[keyPressed, eventTime] = FORPCheck();
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(장치 개요)* | 구형 fORP 패드는 `FORP` 폴더의 `FORPCheck`, `FORPWait`, `FORPQueueClear`로 조회 | — |

## 주의할 점

- `PsychHardware` 문서에서 `FORP`는 구형(obsolete) 지원 모듈로 분류됩니다.
- 최신 USB 키보드 에뮬레이션 모드를 지원하는 반응 패드는 `KbCheck`·`KbQueueCheck` 계열 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [FORP](FORP.md), [FORPCheck](FORPCheck.md), [FORPWait](FORPWait.md), [PsychHardware](PsychHardware.md)</sub>
