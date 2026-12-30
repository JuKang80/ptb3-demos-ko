# KbStrokeWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbStrokeWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbStrokeWait — 단일 키 입력 한 번 기다리기](../../docs/PsychBasic/KbStrokeWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[secs, keyCode, deltaSecs] = KbStrokeWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

`KbStrokeWait`는 참가자의 단일 키 입력(keystroke)을 기다립니다. 즉, 먼저 키보드의 모든 키가 떼어질 때까지 기다린 다음, 키를 한 번 눌렀다가 다시 떼는 단일 키 입력을 기다립니다. 참가자가 "키 입력"을 마치고 키를 떼면, `KbStrokeWait`는 키가 눌린 시점의 키보드 상태와 타임스탬프를 반환합니다.

선택적 마감 시각 `'untilTime'`에 도달한 경우에도 반환합니다.

이 함수는 `KbWait(deviceNumber, 3, ...)`와 동일하게 동작하는 편의 래퍼(convenience wrapper)이므로, 동작 방식과 반환값에 대한 자세한 내용은 `"help KbWait"`를 참고합니다.

보통 참가자에게 단일 문자를 입력받거나 무언가를 확인받을 때(예: "다음 시행 블록을 시작할 준비가 되면 아무 키나 누르세요") 이 함수를 사용합니다.

---

### 관련 항목 (See also)

`KbPressWait`, `KbReleaseWait`, `KbWait`, `KbCheck`, `KbStrokeWait`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbStrokeWait.m`
