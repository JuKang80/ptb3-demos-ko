# ResponsePixx('Close') — ResponsePixx 연결 닫기

진행 중인 ResponsePixx 버튼 반응 로깅을 모두 중단하고 버튼 조명을 끈 뒤 DataPixx 디지털 입력 포트를 초기화하는 명령입니다.

## 자주 쓰는 예시

```matlab
ResponsePixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 로깅 종료, 버튼 조명 끄기, DataPixx 디지털 입력 포트 리셋 수행 | — |

## 주의할 점

- 실험 종료 또는 예외 처리 블록에서 호출해 버튼 조명과 DataPixx 디지털 입력 상태를 깨끗하게 정리합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('Open')](ResponsePixx-Open.md), [ResponsePixx('StopNow')](ResponsePixx-StopNow.md)</sub>
