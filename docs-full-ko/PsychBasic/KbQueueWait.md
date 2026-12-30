# KbQueueWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueWait — 키보드 큐에서 키 입력 기다리기](../../docs/PsychBasic/KbQueueWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
secs = KbQueueWait([deviceIndex][, forWhat=0][, untilTime=inf])
```

임의의 키가 눌릴 때까지 기다리고 그 눌림 시각을 반환합니다. 선택적 `'forWhat'` 매개변수는 어떤 종류의 이벤트를 기다릴지 제어합니다(`KbWait`와 유사합니다).

`forWhat`:
- `0`: 키가 눌려 있는 상태가 되는 즉시 반환합니다.
- `1`: 눌려 있는 키가 하나도 없는 상태가 되는 즉시 반환합니다.
- `2`: 새로운 키 눌림을 기다립니다(함수 진입 시 이미 눌려 있던 키는 무시됩니다): `waitForAllKeysReleased -> waitForKeypress`
- `3`: `2`와 마찬가지로 키 입력(keystroke)을 기다리되, 키를 누른 뒤 뗄 때까지 기다립니다: `waitForAllKeysReleased -> waitForKeypress -> waitForAllKeysReleased`

선택적 매개변수 `'untilTime'`을 지정하면, 키보드에서 이벤트가 발생했는지 여부와 관계없이 지정한 시각까지만 기다린 뒤 반환합니다.

이 함수 바로 직전에 `KbQueueFlush`를 호출해서는 안 됩니다. 그렇게 이전 이벤트를 지워 버리면, `KbQueueWait`는 함수 진입 시점에 키가 눌려 있는지 여부를 판단할 수 없게 됩니다(이는 네 가지 `forWhat` 모드 모두에서 중요합니다). 이 경우 함수는 눌린 키가 없다고 가정하므로, 예를 들어 비우기 전에 눌렸던 키가 여전히 눌린 상태이더라도 `forWhat`이 `1`일 때 즉시 반환해 버릴 수 있습니다. `KbQueueWait`는 버퍼에 남아 있는 이전 이벤트를 올바르게 처리합니다.

참고(NB): 이전에는 이 함수를 호출하기 전에 `KbQueueFlush`를 사용하는 것이 권장되었습니다. 현재 함수도 이러한 사용 방식에 대한 하위 호환성을 유지합니다. 다만 새로운 권장 사항을 따르기 위해 기존 코드에서 선행 `KbQueueFlush` 호출을 제거할 때는 신중히 검토하고 테스트해야 합니다(잘 동작하는 코드는 함부로 바꾸지 않습니다).

이 명령은 `KbQueueCreate`의 `keyList` 인자를 사용해 비활성화한 키에는 반응하지 않는다는 점에 유의합니다.

`KbQueueWait`는 `KbQueueCheck`를 반복 호출하는 방식으로 구현되어 있으므로, 전역 변수 `ptb_kbcheck_disabledKeys`(`"help DisableKeysForKbCheck"` 참고)에 저장된 키코드에도 반응하지 않습니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueWait.m`
