# KbDemo — 키보드 폴링 입력 데모

> 📘 원문 번역본: [KbDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/KbDemo.md)

`KbCheck`, `KbWait`, `KbName` 같은 저수준 키보드 폴링 함수로 키 입력을 감지하는 방법을 단계별로 보여 주는 데모입니다. 이벤트 큐 기반인 `GetChar`/`CharAvail`과의 차이점도 함께 비교합니다.

## 자주 쓰는 예시

```matlab
KbDemo;  % 키보드 폴링 입력 예제 단계별 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- `KbCheck`/`KbWait`는 타이트한 루프에서 지연이 적은 대신 확인 간격 사이에 짧게 눌렸다 떼인 키를 놓칠 수 있으므로, 비동기 키 버퍼링이 필요하면 `KbQueueDemo`나 `GetChar`/`CharAvail`을 사용합니다.
- Keyspan Digital Media Remote에서도 동작하지만 최대 교대 입력 속도가 2Hz로 느려 정밀한 반응시간 측정에는 적합하지 않습니다.
- 입력 문자가 MATLAB 명령 창에 찍히지 않도록 시작 시 `ListenChar(2)`, 정상 종료와 모든 오류 처리 경로에서 반드시 `ListenChar(0)`을 호출합니다(키보드가 잠기면 `Ctrl+C`로 해제). 파일 위치는 `Psychtoolbox/PsychDemos/KbDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/KbDemo](https://psychtoolbox.org/docs/KbDemo) · 확인: 2026-12-26 · 관련: [KbQueueDemo](KbQueueDemo.md), [KbCheck](../PsychBasic/KbCheck.md), [KbName](../PsychBasic/KbName.md), [KbWait](../PsychBasic/KbWait.md), [GetChar](../PsychBasic/GetChar.md), [CharAvail](../PsychBasic/CharAvail.md), [ListenChar](../PsychBasic/ListenChar.md)</sub>
