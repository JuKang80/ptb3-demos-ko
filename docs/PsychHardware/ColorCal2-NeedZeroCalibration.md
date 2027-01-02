# ColorCal2('NeedZeroCalibration') — 영점 보정 필요 여부 확인

연결된 ColorCal2 장치에 `ZeroCalibration` 실행이 필요한지 여부를 논리값(`true`/`false`)으로 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
if ColorCal2('NeedZeroCalibration')
    isOk = ColorCal2('ZeroCalibration');  % 어두운 상태에서 영점 보정 수행
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'NeedZeroCalibration'`만 전달 | — |

## 주의할 점

- 펌웨어 빌드 `877` 이상 장치는 공장 영점 보정이 되어 있어 `false`를 반환합니다.
- 모든 운영체제(Windows·macOS·Linux)에서 사용할 수 있는 공통 명령입니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('ZeroCalibration')](ColorCal2-ZeroCalibration.md), [ColorCal2('DeviceInfo')](ColorCal2-DeviceInfo.md)</sub>
