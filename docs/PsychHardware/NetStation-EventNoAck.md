# NetStation('EventNoAck') — 수신 확인 없이 이벤트 전송

EGI NetStation 호스트로 이벤트를 전송하되, `NetStation('Event')`와 달리 수신 확인(acknowledgement)을 기다리지 않고 바로 반환합니다.

## 자주 쓰는 예시

```matlab
onsetTime = Screen('Flip', window);
NetStation('EventNoAck', 'STIM', onsetTime, 0.001, 'tria', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `code` | 4글자 이벤트 코드 문자열(예: `'STIM'`) | `'EVEN'` |
| `starttime` | 이벤트 시작 시각(초; `Screen('Flip')`의 VBL 타임스탬프 전달 가능) | 현재 시각 |
| `duration` | 이벤트 지속 시간(초) | `0.001` |
| `keycode`, `keyvalue` | 4글자 키 코드(예: `'tria'`)와 숫자·문자열 값 쌍(임의 횟수 반복 가능) | 생략 가능 |

## 주의할 점

- 공식 문서는 기능 완전성을 위해 포함했을 뿐 수신 확인을 생략하는 것은 권장하지 않는다고 밝힙니다.
- 실시간 지연이 부담되면 `EventNoAck` 대신 `NetStation('Event')`를 블록 끝이나 세션 후반에 일괄 전송하는 방식을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('Event')](NetStation-Event.md), [NetStation('FlushReadbuffer')](NetStation-FlushReadbuffer.md)</sub>
