# Eyelink('SetAddress') — 트래커 컴퓨터 IP 주소 설정

- 원문: https://psychtoolbox.org/docs/Eyelink-SetAddress
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[status =] Eyelink('SetAddress', ipaddress);
```

연결할 eyelink 트래커 컴퓨터의 IP 주소를 설정해요.

기본값이 아닌 IP 주소를 쓰려면 트래커 연결을 열기 전에 이 명령을 호출해요. `ipaddress`는 트래커 주소를 담은 문자열이에요.

반환값은 정상이면 0, 오류면 -1이에요.

같이 보기: Initialize
