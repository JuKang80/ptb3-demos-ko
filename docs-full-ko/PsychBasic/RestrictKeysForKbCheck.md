# RestrictKeysForKbCheck — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/RestrictKeysForKbCheck
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [RestrictKeysForKbCheck — KbCheck·KbWait가 검사할 키 제한](../../docs/PsychBasic/RestrictKeysForKbCheck.md)

---

##### > Psychtoolbox > PsychBasic

`KbCheck` 등의 동작을 키보드의 일부 키 집합으로 제한합니다.

```matlab
oldenablekeys = RestrictKeysForKbCheck([enablekeys])
```

`KbCheck`와 `KbWait`가 검사하고 사용할 키들의 키코드 벡터를 지정합니다. 이 기능은 예를 들어 실행 시간을 절약하기 위해 특정 키만 활성화할 때 유용합니다. 함수는 이전에 활성화되어 있던 키 집합을 반환합니다.

예시: 키코드 4, 6, 7에 해당하는 키만 활성화하려면 다음과 같이 실행합니다.

```matlab
RestrictKeysForKbCheck([4, 6, 7]);
```

빈 벡터를 전달하여 `RestrictKeysForKbCheck([]);`를 호출하면 모든 키가 다시 활성화됩니다.

주의(Caution): 이 설정은 `"clear all"` 명령을 실행하면 "비어 있음(empty)" 상태로 초기화됩니다. 즉, `"clear all"` 이후에는 모든 키가 다시 활성화됩니다.

### 배경 정보 (Background info)

일부 노트북 사용자는 "고착된 키(stuck keys)" 문제를 겪습니다. 일부 키가 항상 눌린 상태(`down`)로 보고되어 `KbWait`가 즉시 반환되고 `KbCheck`가 항상 `keyIsDown == 1`을 반환하는 현상입니다. 이는 대개 특수 기능 키 때문입니다. 이러한 키나 시스템 기능에는 제조사별 고유 키코드가 할당되며, 예를 들어 노트북 덮개의 상태(열림/닫힘)가 특정 특수 키코드로 보고될 수 있습니다. 노트북 덮개가 열려 있는 동안에는 이 키가 항상 눌린 것으로 보고됩니다. `KbCheck`와 `KbWait`가 사용할 키코드의 하위 집합만 전달하면 원치 않는 다른 모든 키를 무시하여 이 문제를 우회할 수 있습니다.

또 다른 장점은 MacOS/X 시스템에서 `KbCheck` 등의 실행 속도가 크게 향상된다는 점입니다. MacOS/X에서는 `KbCheck`의 실행 시간이 검사할 키의 개수에 비례합니다.

---

### 관련 항목 (See also)

`FlushEvents`, `KbName`, `KbDemo`, `KbWait`, `KbCheck`, `GetChar`, `CharAvail`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/RestrictKeysForKbCheck.m`
