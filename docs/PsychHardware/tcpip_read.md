# tcpip_read — tcpip 연결에서 바이트·지정 타입 배열 비차단 읽기

> 📘 원문 번역본: [tcpip_read — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_read.md)

열린 `tcpip` 연결의 수신 버퍼에서 최대 `len`개의 바이트(`char`) 또는 지정한 MATLAB 데이터 타입(`'double'`, `'uint16'` 등) 원소 배열을 비차단으로 읽는 함수입니다.

## 자주 쓰는 예시

```matlab
rawChars = tcpip_read(fid, 20);              % 최대 20바이트 문자열 읽기
dblData  = tcpip_read(fid, 20, 'double');    % double 원소 최대 20개 읽기
u16Data  = tcpip_read(fid, 1024, 'uint16');  % uint16 원소 최대 1024개 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `len` | 읽을 최대 바이트 또는 원소 개수 | 필수 |
| `datatype` | 반환할 데이터 타입 문자열(`fwrite` 기준: `'double'`, `'uint16'` 등) | `'char'` (바이트 단위) |

## 주의할 점

- 비차단(non-blocking)으로 동작하므로 수신 버퍼에 읽을 데이터가 부족하면 `len`에 도달하기 전에 즉시 현재 가용량만 반환합니다.
- 구형 `tcpip` 1.x에서 `char` 외 타입 변환은 상대적으로 느리므로 대량 바이너리 전송에는 2.x API인 `pnet(con, 'read', ...)` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_read](https://psychtoolbox.org/docs/tcpip_read) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_readln](tcpip_readln.md), [tcpip_viewbuff](tcpip_viewbuff.md), [tcpip_write](tcpip_write.md)</sub>
