# ColorCal2('DeviceInfo') — ColorCal2 펌웨어·시리얼 정보 조회

연결된 ColorCal2 색 측정기의 펌웨어 버전, 8자리 시리얼 번호, 펌웨어 빌드 번호를 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
devInfo = ColorCal2('DeviceInfo');
fprintf('시리얼: %s, 빌드: %d\n', devInfo.serialNumber, devInfo.buildNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DeviceInfo'`만 전달 | — |

## 주의할 점

- 반환 구조체에는 `romVersion`(펌웨어 버전), `serialNumber`(8자리 시리얼 번호), `buildNumber`(펌웨어 빌드 번호) 필드가 포함됩니다.
- 모든 운영체제(Windows·macOS·Linux)에서 사용할 수 있으며, `buildNumber`가 `877` 이상이면 공장 영점 보정이 적용된 장치입니다.

---
<sub>출처: [psychtoolbox.org/docs/ColorCal2](https://psychtoolbox.org/docs/ColorCal2) · 확인: 2026-12-24 · 관련: [ColorCal2](ColorCal2.md), [ColorCal2('NeedZeroCalibration')](ColorCal2-NeedZeroCalibration.md), [ColorCal2('Close')](ColorCal2-Close.md)</sub>
