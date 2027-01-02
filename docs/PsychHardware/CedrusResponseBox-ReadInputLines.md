# CedrusResponseBox('ReadInputLines') — 커넥터 입력 라인 현재 상태 읽기

RJ-45 액세서리 커넥터의 입력 라인 8개 상태를 활성(`1`)·비활성(`0`) 벡터로 읽어 오는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
CedrusResponseBox('SetConnectorMode', boxHandle, 'GeneralPurpose');
inputLines = CedrusResponseBox('ReadInputLines', boxHandle);  % 길이 8의 0/1 벡터
isLine0Active = (inputLines(1) == 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 액세서리 커넥터 모드가 `'GeneralPurpose'`로 설정되어 있을 때만 유효하며, XID 명령 `'ar'`에 대응합니다.
- 입력 상태를 읽기 전에 이벤트 큐에 대기 중이던 모든 버튼 이벤트가 자동으로 버려집니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('DefineInputLinesAndLevels')](CedrusResponseBox-DefineInputLinesAndLevels.md), [CedrusResponseBox('SetConnectorMode')](CedrusResponseBox-SetConnectorMode.md)</sub>
