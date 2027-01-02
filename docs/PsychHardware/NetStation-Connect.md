# NetStation('Connect') — NetStation 호스트 연결

TCP/IP 네트워크를 통해 EGI NetStation EEG 기록 호스트 컴퓨터에 연결합니다.

## 자주 쓰는 예시

```matlab
[status, errMsg] = NetStation('Connect', '10.10.10.42', 55513);
if status ~= 0
    error('NetStation 연결 실패: %s', errMsg);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `host` | NetStation 호스트 이름 또는 IP 주소 문자열(예: `'187.14.176.12'`) | 필수 |
| `port` | 통신에 사용할 TCP/이더넷 포트 번호 | `55513` |
| `status`, `errormsg` *(반환)* | 성공 시 `0`, 실패 시 0이 아닌 코드 / 오류 메시지 문자열 | — |

## 주의할 점

- 모든 `NetStation` 하위 명령은 `[status, errormsg]` 형태로 성공 여부(`0`)와 오류 내용을 반환합니다.
- 연결 직후 기록을 시작하기 전에 `NetStation('Synchronize')` 또는 `NetStation('GetNTPSynchronize')`로 시계를 동기화합니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('Disconnect')](NetStation-Disconnect.md), [NetStation('Synchronize')](NetStation-Synchronize.md)</sub>
