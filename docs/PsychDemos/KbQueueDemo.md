# KbQueueDemo — 키보드 큐 입력 데모

> 📘 원문 번역본: [KbQueueDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/KbQueueDemo.md)

`KbQueueCheck`, `KbQueueWait` 등 저수준 키보드 이벤트 큐 함수로 키 입력을 비동기 수집하는 데모입니다. 처음 네 가지 예제는 `KbDemo`의 예제와 1:1로 대응합니다.

## 자주 쓰는 예시

```matlab
KbQueueDemo;     % 기본 키보드 장치로 키보드 큐 입력 데모 실행
KbQueueDemo(0);  % 특정 deviceIndex 키보드 장치 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 입력을 수집할 키보드 장치 인덱스 | 기본 키보드 장치 |

## 주의할 점

- `KbQueueCreate`로 큐를 만들고 `KbQueueStart`로 수집을 시작하면 코드가 폴링하지 않는 동안의 짧은 키 입력도 OS가 백그라운드에서 놓치지 않고 기록합니다.
- `GetChar`/`CharAvail`과 달리 Shift·Ctrl 같은 수정자 키 단독 입력도 감지할 수 있으며, 타임스탬프가 `GetSecs` 시간 기준과 일치하고 `KbCheck`보다 정확합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/KbQueueDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueDemo](https://psychtoolbox.org/docs/KbQueueDemo) · 확인: 2026-12-26 · 관련: [KbDemo](KbDemo.md), [KbQueueCheck](../PsychBasic/KbQueueCheck.md), [KbQueueWait](../PsychBasic/KbQueueWait.md), [KbQueueCreate](../PsychBasic/KbQueueCreate.md), [KbQueueStart](../PsychBasic/KbQueueStart.md), [KbName](../PsychBasic/KbName.md), [GetSecs](../PsychBasic/GetSecs.md)</sub>
