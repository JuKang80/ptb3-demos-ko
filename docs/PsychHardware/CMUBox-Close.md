# CMUBox('Close') — 반응 박스 연결 닫기

`CMUBox('Open')`으로 연 시리얼 반응 박스와의 통신 연결을 종료하고 핸들을 해제하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CMUBox('Open', 'pst', 'COM3');
% ... 실험 중 이벤트 수집 ...
CMUBox('Close', boxHandle);  % 반응 박스 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CMUBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- `CMUBox('Close', handle)`을 호출한 이후에는 해당 `handle`이 무효가 되므로 `GetEvent`나 `Status`에 다시 넘기면 안 됩니다.
- 실험 스크립트가 예기치 않게 종료되더라도 시리얼 포트가 잠기지 않도록 `try ... catch` 정리 블록에 넣어 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/CMUBox](https://psychtoolbox.org/docs/CMUBox) · 확인: 2026-12-25 · 관련: [CMUBox](CMUBox.md), [CMUBox('Open')](CMUBox-Open.md), [CMUBox('GetEvent')](CMUBox-GetEvent.md), [CMUBox('Status')](CMUBox-Status.md)</sub>
