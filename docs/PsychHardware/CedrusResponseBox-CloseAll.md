# CedrusResponseBox('CloseAll') — 모든 Cedrus 반응 박스 연결 일괄 닫기

열려 있는 모든 Cedrus 반응 박스 연결을 한 번에 닫고 포트를 해제하는 정리용 편의 하위 명령입니다.

## 자주 쓰는 예시

```matlab
try
    boxHandle = CedrusResponseBox('Open', 'COM3');
    % ... 실험 루프 ...
catch err
    CedrusResponseBox('CloseAll');  % 오류 발생 시 열려 있는 모든 Cedrus 박스 닫기
    rethrow(err);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'CloseAll'`만 전달 | — |

## 주의할 점

- 실행 후 기존에 발급받은 모든 Cedrus 반응 박스 핸들이 무효화됩니다.
- 핸들 변수를 잃어버렸거나 디버깅 중 스크립트가 중단됐을 때 MATLAB 명령 창에서 `CedrusResponseBox('CloseAll')`을 호출하면 시리얼 포트를 빠르게 복구할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('Close')](CedrusResponseBox-Close.md), [CedrusResponseBox('Open')](CedrusResponseBox-Open.md)</sub>
