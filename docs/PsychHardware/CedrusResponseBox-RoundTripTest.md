# CedrusResponseBox('RoundTripTest') — 시리얼 왕복 지연 100회 측정

PTB와 반응 박스 사이에서 데이터를 100회 왕복 전송하여 통신 지연 표본 벡터(초 단위, ms 해상도)를 반환하는 진단용 하위 명령입니다.

## 자주 쓰는 예시

```matlab
roundtrip = CedrusResponseBox('RoundTripTest', boxHandle);
fprintf('왕복 지연 중앙값: %.2f ms (표준편차: %.2f ms)\n', ...
    median(roundtrip) * 1000, std(roundtrip) * 1000);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- `CedrusResponseBox('Open')` 호출 시 왕복 지연 측정이 자동으로 실행되므로 일반 실험 코드에서는 별도로 부를 일이 드뭅니다.
- 측정 결과는 `GetBaseTimer`의 시리얼 지연 보정에 활용되며, 실행 전에 큐에 남아 있던 버튼 이벤트는 모두 삭제됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('GetBaseTimer')](CedrusResponseBox-GetBaseTimer.md), [CedrusResponseBox('GetDeviceInfo')](CedrusResponseBox-GetDeviceInfo.md)</sub>
