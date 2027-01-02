# CedrusResponseBox('Close') — Cedrus 반응 박스 연결 닫기

지정한 Cedrus 반응 박스(`handle`)와의 시리얼·USB 연결을 닫고 해당 핸들을 해제하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CedrusResponseBox('Open', 'COM3');
% ... 실험 중 버튼 입력 수집 ...
CedrusResponseBox('Close', boxHandle);  % 반응 박스 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 이 명령을 실행한 뒤에는 `handle`이 무효가 되므로 다른 `CedrusResponseBox` 하위 명령에 다시 넘기면 안 됩니다.
- 실험이 오류로 중단돼도 포트가 잠기지 않도록 `try ... catch` 정리 블록에서 `Close` 또는 `CloseAll`을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('Open')](CedrusResponseBox-Open.md), [CedrusResponseBox('CloseAll')](CedrusResponseBox-CloseAll.md)</sub>
