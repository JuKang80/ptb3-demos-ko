# GetMouseIndices — 연결된 마우스·포인팅 장치 인덱스 조회

> 📘 원문 번역본: [GetMouseIndices — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetMouseIndices.md)

컴퓨터에 연결된 마우스와 포인팅 장치의 장치 인덱스, 제품명, 상세 정보 배열을 운영체제 방식에 맞춰 반환합니다.

## 자주 쓰는 예시

```matlab
[mouseIndices, productNames, allInfo] = GetMouseIndices('slavePointer');
[mouseX, mouseY, buttons] = GetMouse(window, mouseIndices(1));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `typeOnly` | Linux 전용 포인터 유형 필터(`'masterPointer'`=커서 대응 마스터, `'slavePointer'`=개별 물리 슬레이브) | OS 기본값 |
| `productName` | 필터링할 마우스 제품명 문자열 | 모든 마우스 반환 |
| `serialNumber` | 필터링할 장치 일련번호(문자열) | 필터링 안 함 |
| `locationID` | USB 연결 포트 위치 숫자 ID | 필터링 안 함 |
| `mouseIndices` *(반환)* | 일치하는 마우스 장치 인덱스 벡터 | — |
| `productNames` *(반환)* | 각 인덱스에 대응하는 제품명 셀 배열 | — |
| `allInfo` *(반환)* | 각 마우스의 상세 장치 정보 | — |

## 주의할 점

- Linux에서 `KbCheck`·`KbWait` 같은 키보드 조회 함수로 마우스 버튼 누름을 읽으려면 반드시 `typeOnly='slavePointer'`로 얻은 슬레이브 포인터 인덱스를 사용합니다.
- Windows에서는 개별 마우스를 구분해 열거하지 못하며 모든 포인팅 장치가 하나로 합쳐져 취급됩니다.

---
<sub>출처: [psychtoolbox.org/docs/GetMouseIndices](https://psychtoolbox.org/docs/GetMouseIndices) · 확인: 2026-12-23 · 관련: [GetMouse](../PsychBasic/GetMouse.md), [GetKeyboardIndices](GetKeyboardIndices.md), [GetKeypadIndices](GetKeypadIndices.md), [GetGamepadIndices](GetGamepadIndices.md), [PsychHID](PsychHID.md)</sub>
