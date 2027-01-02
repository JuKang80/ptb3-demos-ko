# GetKeyboardIndices — 연결된 키보드 장치 인덱스 조회

> 📘 원문 번역본: [GetKeyboardIndices — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetKeyboardIndices.md)

컴퓨터에 연결된 USB HID 장치 중 키보드의 `PsychHID` 장치 인덱스, 제품명, 상세 정보 셀 배열을 반환합니다.

## 자주 쓰는 예시

```matlab
[keyboardIndices, productNames, allInfos] = GetKeyboardIndices();
deviceIdx = keyboardIndices(1);
[keyIsDown, secs, keyCode] = KbCheck(deviceIdx);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `productName` | 필터링할 키보드 제품명 문자열 | 모든 키보드 반환 |
| `serialNumber` | 필터링할 장치 일련번호(문자열) | 필터링 안 함 |
| `locationID` | USB 연결 포트 위치 숫자 ID | 필터링 안 함 |
| `keyboardIndices` *(반환)* | 일치하는 키보드 장치 인덱스 벡터 | — |
| `productNames` *(반환)* | 각 인덱스에 대응하는 제품명 셀 배열 | — |
| `allInfos` *(반환)* | 각 키보드의 전체 장치 정보 구조체 셀 배열 | — |

## 주의할 점

- Windows에서는 개별 물리 키보드를 구분해 열거할 수 없으며, 모든 키보드가 하나의 통합 키보드로 취급됩니다.
- 참가자용 키보드와 실험자용 키보드가 따로 연결된 macOS·Linux 환경에서는 `productName`·`serialNumber`·`locationID`로 특정 키보드를 정확히 선택할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/GetKeyboardIndices](https://psychtoolbox.org/docs/GetKeyboardIndices) · 확인: 2026-12-23 · 관련: [GetKeypadIndices](GetKeypadIndices.md), [GetGamepadIndices](GetGamepadIndices.md), [GetMouseIndices](GetMouseIndices.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
