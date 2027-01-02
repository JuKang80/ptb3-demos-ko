# tcpip_close — 열린 tcpip 연결 닫기

> 📘 원문 번역본: [tcpip_close — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_close.md)

- 원문: https://psychtoolbox.org/docs/tcpip_close
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
tcpip_close(fid)
```

열린 tcpip 연결을 닫아요. 원문은 "closes a open tcpip connection"이라고 적어요.
[역주] a open은 an open의 문법 오류로 보여요. 인자가 없으면 기본 연결을 닫는다고 해요. 원문은 "No arg.=> Close default."라고 적어요.

fid는 tcpip_open이 반환한, 열린 tcpip 연결의 파일 id예요.
