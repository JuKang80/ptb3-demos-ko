# PsychHID('RawState') — HID 요소의 원시 상태

- 원문: https://psychtoolbox.org/docs/PsychHID (사용법), https://psychtoolbox.org/docs/PsychHID-CalibratedState (RawState 설명)
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌 (단독 페이지는 이번 실행 검색에서 직접 회수되지 않아 개요 사용법과 CalibratedState 설명으로 재구성, 단독 페이지 본문은 미확인)

```matlab
elementState = PsychHID('RawState', deviceNumber, elementNumber)
```

지정한 장치의 지정한 요소(element)가 지금 보고하는 실제 상태값을 그대로 반환해요. 요소 상태에는 명목 범위와 실제 범위가 있는데, 조이스틱 같은 회전 요소는 실제 보고 범위가 명목 범위보다 작을 수 있어요.

보정된 값이 필요하면 `PsychHID('CalibratedState', deviceNumber, elementNumber)`를 써요. 그쪽은 RawState가 반환한 실제 상태를, `PsychHID('Elements')`가 돌려주는 요소 구조체의 `calMin`·`calMax` 필드로 스케일링한 값이에요. 그래서 RawState는 보정 전 원시값, CalibratedState는 관측된 극값 기준으로 맞춘 값으로 구분하면 돼요.

원문 CalibratedState 페이지는 이 관계를 "scalled"라고 적어요.
[역주] scaled의 오타예요. 같은 페이지의 "than than", "Insure"도 각각 than 중복, Ensure의 오표기로 보여요.

반환값의 단위와 요소 종류별 의미는 장치와 요소에 따라 달라지며, 이번에 확인한 원문 범위에서는 미확인이에요.
