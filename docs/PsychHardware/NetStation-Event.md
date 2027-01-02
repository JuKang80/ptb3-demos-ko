# NetStation('Event') — 호스트에 이벤트 전송

EGI NetStation 호스트로 이벤트 마커(코드, 시작 시각, 지속 시간, 키-값 쌍)를 전송하고 수신 확인(acknowledgement)을 기다립니다.

## 자주 쓰는 예시

```matlab
onsetTime = Screen('Flip', window);
NetStation('Event', 'STIM', onsetTime, 0.001, 'tria', 1, 'cond', 'face');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `code` | 4글자 이벤트 코드 문자열(예: `'STIM'`) | `'EVEN'` |
| `starttime` | 이벤트 시작 시각(초; `Screen('Flip')`의 VBL 타임스탬프 전달 가능) | 현재 시각 |
| `duration` | 이벤트 지속 시간(초) | `0.001` |
| `keycode`, `keyvalue` | 4글자 키 코드(예: `'tria'`)와 숫자·문자열 값 쌍(임의 횟수 반복 가능) | 생략 가능 |
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- 수신 확인을 기다리는 동안 네트워크 지연이 생길 수 있으므로, 타이밍이 민감한 시행에서는 타임스탬프를 저장해 두었다가 블록이나 세션 후반에 몰아서 전송할 수 있습니다.
- 수신 확인을 건너뛰는 `NetStation('EventNoAck')`보다 안정적인 `NetStation('Event')` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('EventNoAck')](NetStation-EventNoAck.md), [NetStation('Synchronize')](NetStation-Synchronize.md)</sub>
