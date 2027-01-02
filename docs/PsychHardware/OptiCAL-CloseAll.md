# OptiCAL('CloseAll') — 모든 OptiCAL 연결 닫기

현재 열려 있는 모든 CRS OptiCAL 휘도계 연결을 일괄적으로 닫습니다.

## 자주 쓰는 예시

```matlab
OptiCAL('CloseAll');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 추가 인자 없이 열려 있는 모든 OptiCAL 포트를 닫음 | — |

## 주의할 점

- 실험 중 예외가 발생해 핸들을 잃어버렸을 때 정리(cleanup) 용도로 유용합니다.
- 특정 연결 하나만 닫을 때는 `OptiCAL('Close', handle)`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/OptiCAL](https://psychtoolbox.org/docs/OptiCAL) · 확인: 2026-12-26 · 관련: [OptiCAL](OptiCAL.md), [OptiCAL('Close')](OptiCAL-Close.md), [OptiCAL('Open')](OptiCAL-Open.md)</sub>
