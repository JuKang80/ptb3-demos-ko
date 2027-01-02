# PsychRTBox('GetSecs') — 기록된 이벤트와 호스트 타임스탬프 가져오기

RTBox 내부 버퍼에 기록된 버튼·트리거 이벤트를 호스트 `GetSecs` 시간(`time`), 이벤트 이름(`event`), 박스 원본 시간(`boxtime`)으로 읽어 오는 명령입니다.

## 자주 쓰는 예시

```matlab
[eventTimes, events, boxTimes] = PsychRTBox('GetSecs', boxHandle, 0.1, 2.0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `interTimeout` | 새 이벤트가 없을 때 대기할 시간(초, 0보다 큰 양수) | `0.1` |
| `maxTimeout` | 이벤트가 이어질 때 전체 대기 상한(초) | `interTimeout` |
| `maxItems` | 수집할 최대 이벤트 개수 | `inf` |

## 주의할 점

- 기본 이벤트 이름은 `'1'`~`'4'`(누름), `'1up'`~`'4up'`(뗌), `'pulse'`, `'light'`, `'tr'`(펌웨어 v3.0+), `'serial'`이며, 대기 이벤트가 없으면 빈 벡터를 반환합니다.
- 박스가 감지한 이벤트가 USB를 거쳐 PC에 도착하기까지 최대 16~32 ms 걸릴 수 있으므로 타임아웃을 지나치게 짧게 잡지 않습니다.
- 반환된 `time`은 `Screen('Flip')`, `PsychPortAudio`, `KbCheck`와 같은 `GetSecs` 기준이므로 반응시간을 바로 차감 계산할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('BoxSecs')](PsychRTBox-BoxSecs.md), [PsychRTBox('ButtonNames')](PsychRTBox-ButtonNames.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md)</sub>
