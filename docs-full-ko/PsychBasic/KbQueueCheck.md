# KbQueueCheck — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueCheck
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueCheck — 키보드 큐에서 누적 키 입력 조회](../../docs/PsychBasic/KbQueueCheck.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck([deviceIndex])
```

이 함수(`KbQueueCheck`), `KbQueueStart`, 또는 `KbQueueWait`의 가장 최근 호출 이후 지정한 장치에서 발생한 키 입력 데이터를 가져옵니다. 이미 채점(scored)된 이벤트는 모두 지우지만, 아직 처리 중인 미채점(unscored) 이벤트는 큐에 남아 있을 수 있습니다.

- `pressed`: 키가 눌렸는지 여부를 나타내는 불리언(boolean) 값입니다.
- `firstPress`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 처음 눌린 시각을 나타내는 배열입니다.
- `firstRelease`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 처음 떼어진 시각을 나타내는 배열입니다.
- `lastPress`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 가장 최근에 눌린 시각을 나타내는 배열입니다.
- `lastRelease`: `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 각 키가 가장 최근에 떼어진 시각을 나타내는 배열입니다.

`firstPress`, `firstRelease`, `lastPress`, `lastRelease`에서 시각 값이 `0`이면, `KbQueueCheck` 또는 `KbQueueStart`의 가장 최근 호출 이후 해당 키에 대한 이벤트가 감지되지 않았음을 의미합니다.

특정 키를 식별하려면 `KbName`을 사용합니다(예: `KbName(firstPress)`로 이벤트가 발생한 키 목록을 생성합니다).

`KbCheck`와의 호환성을 위해 `ptb_kbcheck_disabledKeys`(`"help DisableKeysForKbCheck"` 참고)에 저장된 키코드는 `pressed`가 참(`true`)을 반환하게 만들지 않으며, 반환되는 배열에서도 모두 `0`으로 처리됩니다. 그러나 더 나은 대안은 `KbQueueCreate`에 `keyList` 인자를 지정하는 것입니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueCheck.m`
