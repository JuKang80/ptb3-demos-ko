# NetStation('StopRecording') — 기록 종료 지시

연결된 EGI NetStation 호스트에 진행 중인 EEG 데이터 기록을 종료하라고 지시합니다.

## 자주 쓰는 예시

```matlab
[status, errMsg] = NetStation('StopRecording');
NetStation('Disconnect');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- 블록 끝에서 일괄 전송할 이벤트가 남아 있다면 `StopRecording`을 호출하기 전에 모두 전송을 마쳐야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('StartRecording')](NetStation-StartRecording.md), [NetStation('Disconnect')](NetStation-Disconnect.md)</sub>
