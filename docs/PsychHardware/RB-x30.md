# RB-x30 — Cedrus RB-x30 반응 버튼 박스 계열

`PsychHardware`에서 `CedrusResponseBox` 드라이버가 지원하는 Cedrus 사의 RB-x30(RB-530, RB-730, RB-830 등) XID 프로토콜 반응 버튼 박스 계열입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CedrusResponseBox('Open', 'COM3');
evt = CedrusResponseBox('WaitButtonPress', boxHandle);
CedrusResponseBox('Close', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(하드웨어 장치 항목)* | 별도 함수가 아니며 `CedrusResponseBox` 인터페이스를 통해 제어 | — |

## 주의할 점

- 세부 연결 절차, 포트 지정 및 타이밍 주의 사항은 `CedrusResponseBox` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('Open')](CedrusResponseBox-Open.md), [CedrusResponseBox('WaitButtonPress')](CedrusResponseBox-WaitButtonPress.md)</sub>
