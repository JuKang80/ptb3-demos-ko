# KbPressWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbPressWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbPressWait — 키 눌림 기다리기 (뗌은 대기 안 함)](../../docs/PsychBasic/KbPressWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[secs, keyCode, deltaSecs] = KbPressWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

`KbPressWait`는 피험자의 단일 키 눌림(single key press)을 기다립니다. 즉, 키보드의 모든 키가 떼어질 때까지 기다린 뒤, 어떤 키가 눌릴 때까지 대기하고, 키 누름이 끝날 때까지(즉, 키를 뗄 때까지) 기다리지 *않고* 즉시 키 눌림 시점의 키보드 상태와 타임스탬프를 반환합니다.

또한 선택적 제한 시각 `'untilTime'`에 도달한 경우에도 반환합니다.

이 함수는 `KbWait(deviceNumber, 2, ...)`와 동일하게 동작하는 편의용 래퍼(convenience wrapper)이므로, 동작 방식과 반환값에 대한 자세한 내용은 `"help KbWait"`를 참고합니다.

보통 피험자에게 응답을 요청하되, 피험자가 키를 잠시 누르고 있더라도 지체 없이 스크립트를 즉시 계속 진행하고자 할 때 이 함수를 사용합니다. 예를 들어 응답 직후 화면을 비우는 등 자극을 즉시 변경하고자 할 때 전형적으로 사용합니다.

---

### 관련 항목 (See also)

`KbPressWait`, `KbReleaseWait`, `KbWait`, `KbCheck`, `KbStrokeWait`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbPressWait.m`
