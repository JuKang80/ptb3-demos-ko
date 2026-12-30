# KbQueueWait — 키보드 큐에서 키 입력 기다리기

> 📘 원문 번역본: [KbQueueWait — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueWait.md)

키보드 큐에서 키 눌림이나 키 뗌 이벤트가 발생할 때까지 기다리고, 해당 시각을 초 단위로 반환합니다. `forWhat`으로 대기 조건을, `untilTime`으로 마감 시각을 지정합니다.

## 자주 쓰는 예시

```matlab
KbQueueCreate;                                  % 기본 키보드 큐 생성
KbQueueStart;                                   % 키보드 이벤트 수집 시작
maxWaitTime = GetSecs + 5.0;                    % 최대 5초 마감 시각 설정
pressTime = KbQueueWait([], 2, maxWaitTime);    % 기존 눌린 키 무시 후 새 키 누름 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 대기할 키보드 큐의 장치 인덱스 | 기본 키보드 큐 |
| `forWhat` | 대기 조건 (`0`: 키 누름 즉시, `1`: 모든 키 뗌 즉시, `2`: 모든 키 뗌 → 키 누름, `3`: 모든 키 뗌 → 키 누름 → 모든 키 뗌) | `0` |
| `untilTime` | 대기를 종료할 마감 시각 (`GetSecs` 기준; 이벤트가 없어도 반환) | `inf` |

## 주의할 점

- **직전 `KbQueueFlush` 호출 금지**: 바로 앞에서 `KbQueueFlush`를 호출하면 진입 시점에 이미 눌린 키를 판별할 수 없어 4가지 `forWhat` 모드 모두에 영향을 줍니다(예: `forWhat=1`일 때 이전부터 눌려 있던 키가 계속 눌려 있어도 즉시 반환). 과거 관행에 따라 작성된 정상 동작 기존 코드에서 `KbQueueFlush`를 제거할 때는 반드시 충분히 테스트합니다.
- **비활성 키 제외**: `KbQueueCreate`의 `keyList`로 비활성화한 키와 `DisableKeysForKbCheck`의 전역 변수 `ptb_kbcheck_disabledKeys`에 등록된 키에는 반응하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueWait](https://psychtoolbox.org/docs/KbQueueWait) · 확인: 2026-12-23 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md), [KbWait](KbWait.md), [DisableKeysForKbCheck](DisableKeysForKbCheck.md)</sub>
