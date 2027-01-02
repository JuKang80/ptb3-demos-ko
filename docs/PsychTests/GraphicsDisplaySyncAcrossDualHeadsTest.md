# GraphicsDisplaySyncAcrossDualHeadsTest — 두 디스플레이 헤드 간 동기화 테스트

> 📘 원문 번역본: [GraphicsDisplaySyncAcrossDualHeadsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTest.md)

두 디스플레이 헤드(`screenids(1)`과 `screenids(2)`)의 스캔아웃(scanout) 및 새로고침 주기 동기화 상태를 측정하고 그래프로 비교하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
GraphicsDisplaySyncAcrossDualHeadsTest;                % 가장 큰 번호의 두 디스플레이 헤드 비교
GraphicsDisplaySyncAcrossDualHeadsTest([1 2], 6000);   % 화면 1·2를 6,000샘플(약 6초) 동안 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenids` | 동기화를 비교할 두 디스플레이 헤드의 화면 번호 2요소 벡터 | 가장 큰 번호의 두 디스플레이 헤드 |
| `nrtrials` | 약 1 ms 간격으로 수행할 샘플링 횟수 | `6000` |
| `driftsync` | `0`이 아니면 주사율 차이를 이용한 실험적 위상 드리프트 동기화 시도 (`0`이면 측정만 수행) | `0` |

## 주의할 점

- 매 샘플마다 두 헤드의 현재 래스터 빔 위치(rasterbeam position)와 마지막 VBL 인터럽트 타임스탬프를 조회한 뒤, 측정이 끝나면 두 헤드 값을 대조하는 그래프를 출력합니다.
- 그래프 해석 방법은 테스트 종료 시 MATLAB 명령 창에 출력되는 도움말 안내를 참고합니다.
- 디스플레이 헤드가 2개 이상 연결되어 있어야 실행되며, Linux 전용 진단과 AMD 동기화 옵션이 필요하면 `GraphicsDisplaySyncAcrossDualHeadsTestLinux`를 사용합니다. 파일 위치는 `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTest](https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTest) · 확인: 2026-12-25 · 관련: [GraphicsDisplaySyncAcrossDualHeadsTestLinux](GraphicsDisplaySyncAcrossDualHeadsTestLinux.md), [BeampositionTest](BeampositionTest.md), [VBLSyncTest](VBLSyncTest.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
