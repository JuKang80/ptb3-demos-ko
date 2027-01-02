# webget_demo — HTTP 웹페이지를 문자열로 내려받는 데모

`pnet`(TCP/UDP/IP Toolbox 2.x API)을 이용해 지정한 URL의 웹페이지를 HTTP로 내려받아 MATLAB 문자열로 반환하는 데모 함수입니다.

## 자주 쓰는 예시

```matlab
htmlStr = webget_demo('https://example.com/');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `url_address` | 내려받을 대상 웹페이지 URL 주소 문자열 | 필수 |

## 주의할 점

- `pnet` 기반의 단순 HTTP 통신 예제이므로 HTTPS·리다이렉션 등이 필요한 현대 웹 요청에는 MATLAB 내장 `webread` 함수를 사용하는 것이 적합합니다.

---
<sub>출처: [psychtoolbox.org/docs/webget_demo](https://psychtoolbox.org/docs/webget_demo) · 확인: 2026-12-24 · 관련: [pnet](pnet.md), [tcp_udp_ip](tcp_udp_ip.md), [webserver_demo](webserver_demo.md), [popmail_demo](popmail_demo.md)</sub>
