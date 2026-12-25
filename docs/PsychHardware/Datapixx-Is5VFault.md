# Datapixx('Is5VFault') — +5V 출력 과전류 여부 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-Is5VFault
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`is5VFault = Datapixx('Is5VFault')` — VESA와 아날로그 입출력(Analog I/O)의 +5V 핀이 500mA보다 많은 전류를 끌어쓰려 하면 0이 아닌 값을 반환해요. Datapixx는 단락(short circuit)으로부터 스스로를 보호하려고 이 출력들을 내부적으로 500mA로 제한해요.

같이 보기: `GetSupplyCurrent`
