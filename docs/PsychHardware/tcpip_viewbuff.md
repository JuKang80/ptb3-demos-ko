# tcpip_viewbuff — 수신 버퍼 데이터를 비우지 않고 미리 보기

열린 `tcpip` 연결의 수신 버퍼에 들어 있는 데이터를 최대 `len`바이트까지 `char` 문자열로 미리 확인하되, 버퍼에서 데이터를 제거하지 않는 함수입니다.

## 자주 쓰는 예시

```matlab
previewStr = tcpip_viewbuff(fid, 64);
actualStr  = tcpip_read(fid, 64);      % 동일한 데이터를 버퍼에서 실제로 꺼냄
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `len` | 미리 볼 최대 문자(바이트) 길이 | 필수 |

## 주의할 점

- 버퍼를 비우지 않으므로 이후 `tcpip_read` 또는 `tcpip_readln`을 호출하면 미리 본 것과 동일한 데이터가 그대로 읽힙니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_viewbuff](https://psychtoolbox.org/docs/tcpip_viewbuff) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_read](tcpip_read.md), [tcpip_readln](tcpip_readln.md)</sub>
