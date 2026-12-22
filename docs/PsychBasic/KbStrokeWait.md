# KbStrokeWait — 단일 키 입력 한 번 기다리기

- 원문: https://psychtoolbox.org/docs/KbStrokeWait
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[secs, keyCode, deltaSecs] = KbStrokeWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

참가자의 단일 키 입력을 기다려요. 먼저 키보드의 모든 키가 떼어지길 기다리고, 그다음 키를 한 번 눌렀다 떼는 동작 전체를 기다려요. 키를 떼어 입력이 끝나면 키 눌림 시점의 키보드 상태와 타임스탬프를 돌려줘요. 선택 인자 마감 시각 `untilTime`에 도달해도 반환해요.

`KbWait(deviceNumber, 3, ...)`와 같은 일을 하는 편의 래퍼라, 동작과 반환값의 자세한 내용은 KbWait 문서를 보세요.

## 쓰임새
참가자에게 문자 하나를 입력받거나, "다음 시행 블록 준비가 되면 아무 키나 누르세요" 같은 확인을 받을 때 주로 써요.
