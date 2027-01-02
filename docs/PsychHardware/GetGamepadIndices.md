# GetGamepadIndices — 연결된 게임패드 장치 인덱스 조회

> 📘 원문 번역본: [GetGamepadIndices — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetGamepadIndices.md)

컴퓨터에 연결된 USB HID 장치 중 게임패드의 `PsychHID` 장치 인덱스, 제품명, 상세 정보 셀 배열을 반환합니다.

## 자주 쓰는 예시

```matlab
[gamepadIndices, productNames, allInfos] = GetGamepadIndices();
if ~isempty(gamepadIndices)
    fprintf('첫 번째 게임패드: %s\n', productNames{1});
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `productName` | 필터링할 게임패드 제품명 문자열 | 모든 게임패드 반환 |
| `serialNumber` | 필터링할 장치 일련번호(문자열) | 필터링 안 함 |
| `locationID` | USB 연결 포트 위치 숫자 ID(Linux X11에서는 `interfaceID`로 매핑) | 필터링 안 함 |
| `gamepadIndices` *(반환)* | 일치하는 게임패드 장치 인덱스 벡터 | — |
| `productNames` *(반환)* | 각 인덱스에 대응하는 제품명 셀 배열 | — |
| `allInfos` *(반환)* | 각 게임패드의 전체 장치 정보 구조체 셀 배열 | — |

## 주의할 점

- Windows에서는 동작하지 않으며, Linux에서는 `help Gamepad`의 Linux X11 드라이버 설정이 필요합니다.
- `locationID`는 동일 USB 포트에서 재부팅 후에도 유지되는 것이 일반적이지만 OS 업그레이드나 OS 버그에 따라 달라질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/GetGamepadIndices](https://psychtoolbox.org/docs/GetGamepadIndices) · 확인: 2026-12-23 · 관련: [Gamepad](Gamepad.md), [GetKeyboardIndices](GetKeyboardIndices.md), [GetKeypadIndices](GetKeypadIndices.md), [PsychHID](PsychHID.md)</sub>
