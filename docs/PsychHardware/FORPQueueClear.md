# FORPQueueClear — fORP HID 장치 리포트 큐 비우기

> 📘 원문 번역본: [FORPQueueClear — 원문 충실 번역](../../docs-full-ko/PsychHardware/FORPQueueClear.md)

지정한 fORP HID 장치(`deviceNumber`)에 쌓여 있는 이전 입력 리포트를 모두 비우는 `FORPCheck` 보조 함수입니다.

## 자주 쓰는 예시

```matlab
FORPQueueClear(deviceNumber);
[keyPressed, eventTime] = FORPCheck();
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 리포트 큐를 비울 fORP HID 장치 인덱스 | 필수 |

## 주의할 점

- 이전 시행에서 남은 버튼 리포트가 다음 시행의 반응으로 오인되지 않도록 시행 시작 전에 호출합니다.
- 경로는 `Psychtoolbox/PsychHardware/FORP/FORPQueueClear.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FORPQueueClear](https://psychtoolbox.org/docs/FORPQueueClear) · 확인: 2026-12-25 · 관련: [FORP](FORP.md), [FORPCheck](FORPCheck.md), [FORPWait](FORPWait.md), [PsychHID](PsychHID.md)</sub>
