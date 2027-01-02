# tcpip_readln — 개행(LF)으로 끝나는 텍스트 한 줄 읽기

> 📘 원문 번역본: [tcpip_readln — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_readln.md)

열린 `tcpip` 연결에서 개행 문자(LF)까지의 완전한 텍스트 한 줄을 비차단으로 읽고, CR·LF 문자를 제외한 문자열과 성공 여부 `ok`를 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
[lineStr, ok] = tcpip_readln(fid, 256);
if ok == 1
    disp(lineStr);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `len` | 한 줄에서 읽을 최대 문자 길이 | 필수 |

## 주의할 점

- 수신 버퍼에 LF까지 완성된 줄이 아직 도착하지 않았으면 빈 문자열을 반환하며, 반환된 문자열에는 CR과 LF가 포함되지 않습니다.
- 완전한 한 줄을 정상 수신한 경우 `ok`가 `1`로 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_readln](https://psychtoolbox.org/docs/tcpip_readln) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_read](tcpip_read.md), [tcpip_viewbuff](tcpip_viewbuff.md)</sub>
