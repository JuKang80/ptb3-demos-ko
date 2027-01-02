# FORP — fORP 광섬유 반응 패드 함수 폴더

> 📘 원문 번역본: [FORP — 원문 충실 번역](../../docs-full-ko/PsychHardware/FORP.md)

Current Designs의 fORP 광섬유 반응 패드(fiber optic response pad) 버튼 입력을 조회하고 큐를 비우는 함수 모음 폴더입니다.

## 자주 쓰는 예시

```matlab
[keyPressed, eventTime] = FORPCheck();   % 현재 버튼 상태 확인
[keyPressed, eventTime] = FORPWait(5);   % 최대 5초간 버튼 누름 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 상태 확인(`FORPCheck`), 버튼 대기(`FORPWait`), 리포트 큐 비우기(`FORPQueueClear`) 함수로 구성 | — |

## 주의할 점

- 위치는 `Psychtoolbox/PsychHardware/FORP/`이며, 키보드의 `KbCheck`·`KbWait`와 유사한 인터페이스를 제공합니다.
- 구형 fORP HID 장치 지원용 모듈로, 최신 fORP 장비가 표준 USB 키보드 에뮬레이션 모드로 동작할 때는 `KbCheck`나 `KbQueueCheck`를 직접 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/FORP](https://psychtoolbox.org/docs/FORP) · 확인: 2026-12-25 · 관련: [FORPCheck](FORPCheck.md), [FORPWait](FORPWait.md), [FORPQueueClear](FORPQueueClear.md), [FiberOpticResponsePad](FiberOpticResponsePad.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
