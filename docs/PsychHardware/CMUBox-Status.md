# CMUBox('Status') — 반응 박스 내부 상태 조회

열려 있는 시리얼 반응 박스(`handle`)의 현재 내부 상태 정보를 구조체로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'pst', 'COM3');
boxStatus = CMUBox('Status', boxHandle);  % 반응 박스 내부 상태 구조체 조회
disp(boxStatus);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CMUBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 유효하지 않거나 이미 `CMUBox('Close')`로 닫힌 `handle`을 전달하면 오류가 발생합니다.
- 반환되는 구조체의 세부 필드는 연결된 `boxtype`과 내부 드라이버 구현에 따라 달라질 수 있으므로 `disp(boxStatus)`로 확인해 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CMUBox](https://psychtoolbox.org/docs/CMUBox) · 확인: 2026-12-25 · 관련: [CMUBox](CMUBox.md), [CMUBox('Open')](CMUBox-Open.md), [CMUBox('GetEvent')](CMUBox-GetEvent.md), [CMUBox('Close')](CMUBox-Close.md)</sub>
