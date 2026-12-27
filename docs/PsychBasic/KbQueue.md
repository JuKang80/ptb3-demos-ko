# KbQueue 계열 — 키 이벤트를 큐로 기록하기

`KbQueueCreate`·`KbQueueStart`·`KbQueueCheck`·`KbQueueStop`·`KbQueueRelease` 함수군으로 키보드와 HID 버튼 이벤트를 백그라운드 큐에 수집합니다. `KbCheck`·`KbWait`보다 짧은 키 입력 누락을 줄이고 누름·뗌 시각을 더 정확히 기록합니다.

## 자주 쓰는 예시

```matlab
KbQueueCreate;                                  % 기본 입력 장치용 키보드 큐 생성
KbQueueStart;                                   % 백그라운드 이벤트 수집 시작
[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck;
KbQueueStop; KbQueueRelease;                    % 수집 중단 및 큐 자원 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 이벤트를 수집할 HID 장치 번호 (키보드·마우스·조이스틱·게임패드 버튼 지원) | 기본 장치 |
| `keyList` | 감지할 키를 지정하는 길이 256의 `double` 벡터 (`0`인 키는 큐에 기록하지 않음) | 전체 키 허용 |
| `numSlots` | 이벤트 버퍼 최대 저장 개수 (주기적으로 비우지 않으면 가득 찼을 때 기록 중단) | `10000` |

`KbQueueCheck`는 직전 `KbQueueCheck`·`KbQueueStart`·`KbQueueWait` 이후의 `pressed`(눌림 여부)와 키별 `firstPress`·`firstRelease`·`lastPress`·`lastRelease` 시각 배열을 반환합니다. 값이 `0`이면 해당 키 이벤트가 없었으며, 보통 `firstPress(targetKey) - stimOnsetTime`으로 반응시간을 계산합니다.

## 주의할 점

- **반복 누름과 반환값 초기화**: `KbQueueCheck` 호출 전 같은 키를 여러 번 누르면 처음과 마지막 누름·뗌 시각만 복원됩니다(다른 키에는 영향 없음). 호출 시 채점된 이벤트가 지워지므로 반환값을 바로 저장합니다.
- **`keyList` 자료형 및 시작 순서**: `keyList`는 `logical`이 아니라 길이 256의 `double` 벡터여야 합니다. `KbQueueStart`를 호출하기 전에는 이벤트가 큐에 들어오지 않으며, `KbQueueRelease` 이후 다시 쓰려면 `KbQueueCreate`부터 호출합니다.
- **macOS 고속 연속 입력**: 이론상 매우 빠른 연타 시 내부 30슬롯 큐가 차서 이벤트가 유실될 수 있으나, 큐가 계속 비워지므로 실제 실험에서는 발생 가능성이 낮습니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueCreate](https://psychtoolbox.org/docs/KbQueueCreate), [psychtoolbox.org/docs/KbQueueCheck](https://psychtoolbox.org/docs/KbQueueCheck) · 확인: 2026-12-22 · 관련: [KbQueueCreate](KbQueueCreate.md), [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md)</sub>
