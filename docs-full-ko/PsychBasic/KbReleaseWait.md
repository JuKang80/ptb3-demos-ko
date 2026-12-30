# KbReleaseWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbReleaseWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbReleaseWait — 모든 키가 떼어지길 기다리기](../../docs/PsychBasic/KbReleaseWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[secs, keyCode, deltaSecs] = KbReleaseWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

`KbReleaseWait`는 키보드의 모든 키가 떼어질 때까지 기다립니다.

선택적 마감 시각 `'untilTime'`에 도달한 경우에도 반환합니다.

이 함수는 `KbWait(deviceNumber, 1, ...)`와 동일하게 동작하는 편의 래퍼(convenience wrapper)이므로, 동작 방식과 반환값에 대한 자세한 내용은 `"help KbWait"`를 참고합니다.

보통 `KbCheck`, `KbWait` 또는 `KbPressWait`를 사용해 응답을 수집한 뒤, 키보드 응답을 받는 새 시행(trial)을 시작하기 전에 모든 키가 유휴 상태(idle)인지 확인하려는 용도로 이 함수를 사용합니다. 다른 접근 방식으로는 `KbStrokeWait`를 사용할 수 있습니다.

---

### 관련 항목 (See also)

`KbPressWait`, `KbReleaseWait`, `KbWait`, `KbCheck`, `KbStrokeWait`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbReleaseWait.m`
