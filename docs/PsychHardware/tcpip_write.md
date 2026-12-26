# tcpip_write — 연결로 배열 보내기

- 원문: https://psychtoolbox.org/docs/tcpip_write
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (예제 포함)

```matlab
unsent = tcpip_write(fid, arg2, arg3, ...)
unsent = tcpip_write(str, arg2, ...)
```

`fid`는 `tcpip_open`이 반환한 파일 id 번호예요. 뒤의 인자들은 연결로 보낼 임의 타입 배열이에요. 첫 인자가 char 배열이면 마지막으로 사용한 fid(현재 연결)를 쓰고, 그 경우 char 배열은 `str=''`일 수도 있어요. 반환값 `unsent`는 보내지 못한 문자가 담긴 문자열이고, 성공하면 빈 char 배열이 반환돼요.

모든 변수는 원래 데이터 타입 그대로, 다만 네트워크 바이트 순서로 보내져요. char 배열은 matlab char 하나당 데이터 바이트 하나로 보내져요. 첫 인자가 스칼라 double이면 파일 id로 써요. 보통은 모든 문자가 보내지지만, 문제가 있으면 일부만 보내지거나 전혀 보내지지 않고, 보내지 못한 문자가 반환돼요. tcpip 툴박스 버전 1.0에서 1.1로 바뀐 동작이라고 적혀 있어요.

예제로는 double 값 `V=23`을 네트워크 바이트 순서로 보내기, `'Hello World!'` 문자열을 바이트 배열로 보내기, `uint16([1 3 0 1024])` 네 값을 네트워크 바이트 순서로 보내기가 있어요.
[역주] 원문은 "arg2, arg2 Arrays of any type to send throw", "Chould be str=''", "usent charecters", "if their is trouble", "non sent characters is returned"라고 적어요. arg2 중복은 arg2, arg3 등으로, throw는 through, Chould는 Could, usent는 unsent, charecters는 characters, their는 there의 오타로 보여요.
