# KbPressWait — 키 눌림 기다리기 (뗌은 안 기다림)

- 원문: https://psychtoolbox.org/docs/KbPressWait
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[secs, keyCode, deltaSecs] = KbPressWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

참가자의 단일 키 눌림을 기다려요. 먼저 모든 키가 떼어지길 기다리고, 그다음 키 눌림을 기다린 뒤, 키를 떼길 기다리지 않고 바로 키보드 상태와 눌림 타임스탬프를 돌려줘요. 선택 인자 마감 시각 `untilTime`에 도달해도 반환해요.

`KbWait(deviceNumber, 2, ...)`와 같은 일을 하는 편의 래퍼라, 자세한 내용은 KbWait 문서를 보세요.

## 쓰임새
참가자 반응을 받고, 참가자가 키를 계속 누르고 있어도 지연 없이 스크립트를 바로 이어 가고 싶을 때 써요. 예를 들어 반응 직후 자극을 바꾸거나 화면을 비우는 경우예요.
