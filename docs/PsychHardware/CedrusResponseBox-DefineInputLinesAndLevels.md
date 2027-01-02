# CedrusResponseBox('DefineInputLinesAndLevels') — 커넥터 입력 라인과 TTL 수준 설정

RJ-45 액세서리 커넥터에서 입력으로 사용할 라인을 지정하고, 기본 TTL 논리 수준과 디바운스 시간을 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
inputLines = [0, 2, 4];  % 0, 2, 4번은 입력, 나머지(1,3,5,6,7)는 출력
CedrusResponseBox('SetConnectorMode', boxHandle, 'GeneralPurpose');
CedrusResponseBox('DefineInputLinesAndLevels', boxHandle, inputLines, 1, 20);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `inputlines` | 입력으로 지정할 라인 번호 벡터(나머지 라인은 자동으로 출력 지정) | 필수 |
| `logiclevel` | 기본 TTL 수준(`1`=기본 Low/상승 시 활성, `0`=기본 High/하강 시 활성) | 필수 |
| `debouncetime` | 입력 이벤트 발생 후 후속 이벤트를 무시할 디바운스 시간(ms) | 필수 |

## 주의할 점

- 액세서리 커넥터 모드가 `'GeneralPurpose'`로 설정되어 있을 때만 유효합니다.
- 내부적으로 XID 명령 `'a4'`, `'a50'`, `'a51'`, `'a6'`에 대응하며, `inputlines`에 포함되지 않은 라인(0~7 중 나머지)은 모두 출력 라인으로 전환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('SetConnectorMode')](CedrusResponseBox-SetConnectorMode.md), [CedrusResponseBox('ReadInputLines')](CedrusResponseBox-ReadInputLines.md), [CedrusResponseBox('SetOutputLineLevels')](CedrusResponseBox-SetOutputLineLevels.md)</sub>
