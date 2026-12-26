# tcpip_viewbuff — 수신 버퍼 내용 미리 보기

- 원문: https://psychtoolbox.org/docs/tcpip_viewbuff
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
str = tcpip_viewbuff(fid, len)
```

`fid`는 연결의 파일 id이고, `len`은 반환 문자열의 최대 길이예요. 반환값 `str`은 char 형태예요. 들어온 버퍼에 있는 내용을 반환하지만 버퍼에서 데이터를 지우지는 않아서, 뒤이어 `tcpip_read()`를 호출하면 같은 문자열이 반환돼요.
[역주] 원문은 "incomming buffert"라고 적어요. incomming은 incoming, buffert는 buffer의 오타로 보여요.
