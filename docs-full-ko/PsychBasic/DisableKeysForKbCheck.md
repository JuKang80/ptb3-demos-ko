# DisableKeysForKbCheck — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DisableKeysForKbCheck
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DisableKeysForKbCheck — KbCheck·KbWait에서 특정 키 무시 설정](../../docs/PsychBasic/DisableKeysForKbCheck.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
olddisabledkeys = DisableKeysForKbCheck([disablekeys])
```

`KbCheck`와 `KbWait`가 무시해야 하는 키들의 키 코드(keycode) 벡터를 지정합니다. 키가 눌린 상태로 고정(stuck)된 경우 등에 특정 키를 비활성화하는 데 유용합니다. 이 함수는 이전에 비활성화되어 있던 키 집합을 반환합니다.

예시: 키 코드 4, 6, 7에 해당하는 키를 비활성화하려면 다음과 같이 실행합니다:

```matlab
DisableKeysForKbCheck([4, 6, 7]);
```

주의(Caution): 이 설정은 `"clear all"` 명령을 실행하면 `"empty"`(빈 상태)로 초기화됩니다!

### 배경 정보 (Background info)

일부 노트북(Laptop) 사용자는 "고착 키(stuck keys)" 문제를 겪었습니다. 일부 키가 항상 "눌림(down)" 상태로 보고되어 `KbWait`가 즉시 반환되고 `KbCheck`가 항상 `keyIsDown == 1`을 보고하는 현상입니다. 이는 종종 특수 기능 키 때문입니다. 이러한 키나 시스템 기능에는 제조사 고유 키 코드가 할당되어 있는데, 예를 들어 노트북 덮개(lid)의 상태(열림/닫힘)가 어떤 특수 키 코드로 보고될 수 있습니다. 노트북 덮개가 열려 있을 때마다 이 키가 눌린 것으로 보고됩니다. `KbCheck`와 `KbWait`가 무시할 키 코드 목록을 전달함으로써 이 문제를 우회할 수 있습니다.

---

### 관련 항목 (See also)

`FlushEvents`, `KbName`, `KbDemo`, `KbWait`, [KbCheck](KbCheck.md), `GetChar`, [CharAvail](CharAvail.md)

- 원문 파일 경로: `Psychtoolbox/PsychBasic/DisableKeysForKbCheck.m`
