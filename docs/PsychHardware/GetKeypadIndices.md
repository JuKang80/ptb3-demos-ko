# GetKeypadIndices — 연결된 숫자 키패드 장치 인덱스 조회

> 📘 원문 번역본: [GetKeypadIndices — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetKeypadIndices.md)

컴퓨터에 연결된 USB HID 장치 중 별도 숫자 키패드(keypad)의 `PsychHID` 장치 인덱스, 제품명, 상세 정보 셀 배열을 반환합니다.

## 자주 쓰는 예시

```matlab
[keypadIndices, productNames, allInfos] = GetKeypadIndices();
if ~isempty(keypadIndices)
    [keyIsDown, secs, keyCode] = KbCheck(keypadIndices(1));
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `productName` | 필터링할 키패드 제품명 문자열 | 모든 키패드 반환 |
| `serialNumber` | 필터링할 장치 일련번호(문자열) | 필터링 안 함 |
| `locationID` | USB 연결 포트 위치 숫자 ID | 필터링 안 함 |
| `keypadIndices` *(반환)* | 일치하는 키패드 장치 인덱스 벡터 | — |
| `productNames` *(반환)* | 각 인덱스에 대응하는 제품명 셀 배열 | — |
| `allInfos` *(반환)* | 각 키패드의 전체 장치 정보 구조체 셀 배열 | — |

## 주의할 점

- Windows에서는 여러 키패드를 개별적으로 구분할 수 없고 하나의 통합 키패드로 취급합니다.
- 외장 USB 숫자 키패드를 반응 박스로 쓸 때 macOS·Linux에서 `KbCheck`·`KbQueueCheck` 대상 장치 인덱스를 얻는 데 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetKeypadIndices](https://psychtoolbox.org/docs/GetKeypadIndices) · 확인: 2026-12-23 · 관련: [GetKeyboardIndices](GetKeyboardIndices.md), [GetGamepadIndices](GetGamepadIndices.md), [GetMouseIndices](GetMouseIndices.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
