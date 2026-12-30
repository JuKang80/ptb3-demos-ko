# KbQueueCheck — 키보드 큐에서 누적 키 입력 조회

> 📘 원문 번역본: [KbQueueCheck — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueCheck.md)

지정한 입력 장치에서 직전 `KbQueueCheck`, `KbQueueStart`, 또는 `KbQueueWait` 호출 이후 발생한 키 입력 데이터를 반환합니다. 호출 시 이미 채점(scored)된 이벤트는 큐에서 비워집니다.

## 자주 쓰는 예시

```matlab
[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck;
if pressed
    pressedKeyNames = KbName(firstPress);       % 이벤트가 발생한 키 이름 목록 조회
    reactionTime = firstPress(spaceKey) - stimOnsetTime;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 키 입력 큐를 조회할 대상 장치 인덱스 | 기본 키보드 큐 조회 |

반환값 `[pressed, firstPress, firstRelease, lastPress, lastRelease]`:
- `pressed`: 키가 눌렸는지 여부를 나타내는 불리언(boolean) 값입니다.
- `firstPress` · `firstRelease`: 각 키가 처음 눌린 시각과 처음 떼어진 시각 배열입니다.
- `lastPress` · `lastRelease`: 각 키가 가장 최근에 눌린 시각과 가장 최근에 떼어진 시각 배열입니다.
- 각 시각 배열에서 값이 `0`이면 해당 키의 이벤트가 감지되지 않았음을 뜻합니다.

## 주의할 점

- 호출 시 이미 채점된 이벤트는 즉시 초기화되므로 반환값을 바로 변수에 저장해야 합니다(아직 처리 중인 미채점 이벤트는 큐에 남아 있을 수 있음).
- 이벤트가 발생한 키를 식별할 때는 `KbName(firstPress)`처럼 `KbName`을 사용합니다.
- `DisableKeysForKbCheck`의 `ptb_kbcheck_disabledKeys`에 등록된 키 코드는 `pressed`를 참으로 만들지 않고 반환 배열에서 `0`으로 지워지지만, 키 필터링에는 `KbQueueCreate` 호출 시 `keyList` 인자를 지정하는 방식을 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueCheck](https://psychtoolbox.org/docs/KbQueueCheck) · 확인: 2026-12-26 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md), [KbName](KbName.md), [DisableKeysForKbCheck](DisableKeysForKbCheck.md)</sub>
