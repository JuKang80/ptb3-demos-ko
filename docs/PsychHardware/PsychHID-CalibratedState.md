# PsychHID('CalibratedState') — 보정된 요소 상태

- 원문: https://psychtoolbox.org/docs/PsychHID-CalibratedState
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부). 호출 구문은 이 페이지에 없어 PsychHID 개요의 사용법(elementState=PsychHID('CalibratedState',deviceNumber,elementNumber))을 따랐어요.

```matlab
elementState = PsychHID('CalibratedState', deviceNumber, elementNumber)
```

지정한 장치의 지정한 요소(element)에 대해 보정된 즉각 상태를 돌려줘요. 요소 상태에는 명목 범위와 실제 범위가 둘 다 있어요. 조이스틱이나 그 밖의 회전 요소에서는 보고되는 상태값의 실제 범위가 명목 범위보다 작아요.

HID 드라이버는 요소가 보고한 가장 극단적인 값을 PsychHID('Elements')가 돌려주는 요소 구조체의 calMin·calMax 필드에 저장해요. 'RawState'가 돌려주는 실제 상태는 calMin과 calMax로 스케일링돼 'CalibratedState'로 반환돼요.

[역주] 원문에 "than than"(than 중복), "scalled"(scaled의 오타), "Insure"(Ensure가 맞음)가 있어요.

'CalibratedState'를 호출하기 전에 장치 요소를 양극단까지 움직여 calMin과 calMax가 진짜 최대·최소값을 담도록 하세요.

## 같이 보기
원문에 같이 보기 항목이 없어요.
