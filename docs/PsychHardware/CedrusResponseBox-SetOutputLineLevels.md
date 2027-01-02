# CedrusResponseBox('SetOutputLineLevels') — 커넥터 출력 라인 상태 설정

RJ-45 액세서리 커넥터의 출력 라인 8개 상태를 활성(`1`)·비활성(`0`)으로 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('SetConnectorMode', boxHandle, 'GeneralPurpose');
outLevels = [1, 1, 1, 1, 0, 0, 0, 0];  % 라인 0~3 활성(1), 라인 4~7 비활성(0)
CedrusResponseBox('SetOutputLineLevels', boxHandle, outLevels);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `outlevels` | 라인 0~7의 출력 상태를 지정하는 길이 8의 `0`/`1` 벡터 | 필수 |

## 주의할 점

- 액세서리 커넥터 모드가 `'GeneralPurpose'`로 설정되어 있을 때만 유효하며, XID 명령 `'ah'`에 대응합니다.
- 입력으로 배정된 라인에는 출력 상태가 적용되지 않으므로 필요 시 `DefineInputLinesAndLevels`로 입출력 핀 구성을 먼저 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('SetConnectorMode')](CedrusResponseBox-SetConnectorMode.md), [CedrusResponseBox('DefineInputLinesAndLevels')](CedrusResponseBox-DefineInputLinesAndLevels.md)</sub>
