# CedrusResponseBox('SetConnectorMode') — 액세서리 커넥터 동작 모드 설정·조회

RJ-45 외부 액세서리 커넥터의 동작 모드를 설정하거나 현재 설정된 모드 문자열을 조회하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('SetConnectorMode', boxHandle, 'GeneralPurpose');  % 입출력 핀 자유 제어
currentMode = CedrusResponseBox('SetConnectorMode', boxHandle);      % 현재 모드 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `mode` | `'GeneralPurpose'`, `'ReflectiveContinuous'`, `'ReflectiveSinglePulse'`, `'ReflectiveDoublePulse'` 중 하나 | 현재 모드 문자열 반환 |

## 주의할 점

- `mode`를 전달하면 설정만 수행하고 아무 값도 반환하지 않으며, `mode`를 생략해야 `currentMode`가 반환됩니다.
- `'GeneralPurpose'`는 `DefineInputLinesAndLevels`·`SetOutputLineLevels`로 핀을 직접 제어하는 모드이며, `'Reflective*'` 모드는 버튼 누름·뗌에 따라 출력 라인 상태나 펄스(1회/2회)를 자동 반영합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('DefineInputLinesAndLevels')](CedrusResponseBox-DefineInputLinesAndLevels.md), [CedrusResponseBox('SetOutputLineLevels')](CedrusResponseBox-SetOutputLineLevels.md), [CedrusResponseBox('ReadInputLines')](CedrusResponseBox-ReadInputLines.md)</sub>
