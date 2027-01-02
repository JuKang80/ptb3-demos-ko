# tcpip_read — tcpip 연결에서 바이트·원소 읽기

> 📘 원문 번역본: [tcpip_read — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_read.md)

- 원문: https://psychtoolbox.org/docs/tcpip_read
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (예시 포함)

```matlab
str=tcpip_read(fid,len,datatype)
str=tcpip_read(fid,len)
```

fid는 파일 id이고, len은 읽을 최대 길이예요. datatype은 선택 인자로, 읽을 데이터 타입을 지정하는 문자 배열이에요.

지정한 개수만큼 문자(바이트)를 읽거나, datatype을 지정하면 그 타입의 원소를 읽어요. 데이터는 지정한 타입으로 반환돼요. 원문은 "Data vill be returned"라고 적어요.
[역주] vill은 will의 오타예요. 데이터 타입 이름은 fwrite를 보라고 해요. 원문은 "Se fwrite"라고 적어요.
[역주] Se는 See의 오타로 보여요.

지금 읽을 문자가 더 없으면 len에 닿기 전에 동작이 중단돼요(논블로킹). 원문은 "interupted", "their is"라고 적어요.
[역주] interrupted, there is의 오타예요.

## 문제

'char' tcpip 스트림에서 타입을 변환하는 건 느리다고 해요. 원문은 "tcpipstream of 'char' is stream is slow"라고 적어요.
[역주] is가 중복된 문장으로 보여요. 이 기능을 쓸 거면 더 좋은 방법이 있다는 걸 알아야 한다고 해요. 원문은 "schuold", "their is"라고 적어요.
[역주] should, there is의 오타예요. MathWorks 사용자 기여 ftp 사이트에 있는 u8read()와 u8write()가, 스크립트에서 나중에 char 스트림을 다른 타입으로 바꾸는 더 좋은 방법일 거라고 해요. 원문은 "afterwords"라고 적어요.
[역주] afterwards의 오타예요. 비슷한 기능이 앞으로 툴박스 안에 들어갈 거라고 해요. 원문은 "Somethink similar"라고 적어요.
[역주] Something의 오타예요.

## 예시

- `data=tcpip_read(fid,20,'double');` — tcpip 연결에서 'double' 타입 원소를 최대 20개 읽어요.
- `data=tcpip_read(fid,20);` — tcpip 연결에서 문자(바이트)를 읽어요.
- `data=tcpip_read(fid,1024,'uint16');` — uint16 타입 원소 1024개를 읽어요.
