# KbReleaseWait — 모든 키가 떼어지길 기다리기

- 원문: https://psychtoolbox.org/docs/KbReleaseWait
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[secs, keyCode, deltaSecs] = KbReleaseWait([deviceNumber][, untilTime=inf][, more optional args for KbWait]);
```

키보드의 모든 키가 떼어지길 기다려요. 선택 인자 마감 시각 `untilTime`에 도달해도 반환해요.

`KbWait(deviceNumber, 1, ...)`와 같은 일을 하는 편의 래퍼라, 자세한 내용은 KbWait 문서를 보세요.

## 쓰임새
KbCheck·KbWait·KbPressWait로 반응을 수집한 뒤, 키보드 반응을 수집하는 새 시행을 시작하기 전에 모든 키가 놀고 있는 상태인지 확인할 때 주로 써요. 다른 접근법으로는 KbStrokeWait가 있어요.
