# GetTouchDeviceIndices — 터치스크린·터치패드 장치 인덱스 조회

> 📘 원문 번역본: [GetTouchDeviceIndices — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetTouchDeviceIndices.md)

`TouchQueueCreate` 등 `TouchXXX` 함수에서 사용할 터치스크린·태블릿·터치패드 장치 인덱스와 제품명·상세 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
[touchIndices, productNames, allInfo] = GetTouchDeviceIndices([], 1);
if ~isempty(touchIndices)
    TouchQueueCreate(window, touchIndices(1));
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `typeOnly` | 포인터 유형(`'masterPointer'`, `'slavePointer'`, `'allPointers'`) | Linux `'slavePointer'`, Windows `'masterPointer'` |
| `touchTypeOnly` | 터치 장치 유형(`0`=터치패드, `1`=터치스크린) | 모든 터치 장치 반환 |
| `productName` | 필터링할 장치 제품명 문자열 | 필터링 안 함 |
| `serialNumber` | 필터링할 장치 일련번호(문자열) | 필터링 안 함 |
| `locationID` | USB 연결 포트 위치 숫자 ID | 필터링 안 함 |
| `touchIndices` *(반환)* | 일치하는 터치 장치 인덱스 벡터 | — |
| `productNames`, `allInfo` *(반환)* | 대응 제품명 셀 배열과 상세 정보 구조체 배열 | — |

## 주의할 점

- Linux에서는 보통 `'slavePointer'` 장치에서만 멀티터치 전체 기능이 정상 동작합니다.
- Windows에서는 실제 터치스크린만 지원하며 터치패드는 지원하지 않고, macOS에서는 현재 빈 결과를 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetTouchDeviceIndices](https://psychtoolbox.org/docs/GetTouchDeviceIndices) · 확인: 2026-12-23 · 관련: [GetTouchDeviceInfo](GetTouchDeviceInfo.md), [GetTouchValuators](GetTouchValuators.md), [TouchQueueCreate](../PsychBasic/TouchQueueCreate.md), [GetMouseIndices](GetMouseIndices.md)</sub>
