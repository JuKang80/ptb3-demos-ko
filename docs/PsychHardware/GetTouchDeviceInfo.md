# GetTouchDeviceInfo — 터치 입력 장치 상세 정보 조회

> 📘 원문 번역본: [GetTouchDeviceInfo — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetTouchDeviceInfo.md)

지정한 터치 장치(`deviceIndex`)의 최대 동시 터치 수, 장치 유형, 원시 valuator 매핑 정보를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
touchIndices = GetTouchDeviceIndices();
deviceInfo = GetTouchDeviceInfo(touchIndices(1));
fprintf('최대 동시 터치 수: %d\n', deviceInfo.maxTouchpoints);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | `GetTouchDeviceIndices`로 얻은 터치 입력 장치 인덱스 | 필수 |
| `info` *(반환)* | `product`, `serialNumber`, `locationID`, `maxTouchpoints`, `touchDeviceType`(`0`=터치패드, `1`=터치스크린), `valuatorInfos` 필드를 담은 구조체 | — |

## 주의할 점

- `info.valuatorInfos`는 터치 이벤트의 원시 `Valuators` 벡터를 압력·거리·방향 등 의미 있는 필드로 해석하는 `GetTouchValuators`에 전달해 사용합니다.
- macOS에서는 터치스크린·터치패드 지원이 구현되어 있지 않아 빈 결과를 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetTouchDeviceInfo](https://psychtoolbox.org/docs/GetTouchDeviceInfo) · 확인: 2026-12-23 · 관련: [GetTouchDeviceIndices](GetTouchDeviceIndices.md), [GetTouchValuators](GetTouchValuators.md), [TouchEventGet](../PsychBasic/TouchEventGet.md)</sub>
