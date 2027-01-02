# VBLSyncTest — VBL 동기화 및 Flip 타이밍 정밀 진단 테스트

> 📘 원문 번역본: [VBLSyncTest — 원문 충실 번역](../../docs-full-ko/PsychTests/VBLSyncTest.md)

현재 시스템에서 `Screen('Flip')`이 모니터 VBL에 얼마나 정확히 동기화되는지 측정하고 5~6개의 진단 그래프로 시각화하는 대표 타이밍 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
VBLSyncTest;                                     % 기본 600프레임 VBL 동기화 테스트
VBLSyncTest(1000, 0, 0.6, 0, 0, 1, 0);           % 1000프레임, 매 VBL Flip, 부하 지터 0.6 IFI, DrawingFinished 사용
VBLSyncTest(100, 10, 6, 1, 0, 1, 0);             % 10 IFI마다 Flip(프레임버퍼 유지)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 측정할 애니메이션 프레임 수 | `600` |
| `numifis` | Flip 사이 대기할 모니터 새로고침 간격(IFI) 수 (`0`이면 매 VBL) | `0` |
| `loadjitter` | 프레임마다 추가할 무작위 연산 부하 최대치(IFI 단위) | `0` |
| `clearmode` | Flip 후 백버퍼 처리 (`0`=배경색 지움, `1`=유지, `2`=정리 생략) | `0` |
| `stereo` | `1`이면 프레임 순차 스테레오 출력 타이밍 테스트 | `0` |
| `flushpipe` | `1`이면 `Screen('DrawingFinished')` 힌트 사용 | `0` |
| `synchronous` | `1`이면 그리기 완료까지 동기 대기(GPU 시간 측정용, 실실험 비권장) | `0` |
| `usedpixx` | `1`=DataPixx/ViewPixx/ProPixx 외부 타임스탬프 검증, `2`=시계 왜곡 보정 포함 | `0` |
| `usevulkan` | `1`이면 OpenGL 대신 Vulkan 디스플레이 백엔드 사용 | `0` |
| `gpumeasure` | `1`이면 프레임별 OpenGL GPU 처리 시간 측정 | `0` |
| `screenNumber` | 테스트할 화면 번호 | `max` |

## 주의할 점

- 결과 그래프 1(연속 VBL 간격)은 지터가 ±1 ms 미만이어야 프레임 드롭 없는 정상 상태이며, 그래프 5(자극 시작과 Flip 반환 차이)는 정상 하드웨어에서 1~2 ms 미만(빠른 시스템에서는 음수)이 이상적입니다.
- `synchronous=1`은 벤치마킹·디버깅 전용으로 그래프 6(누적 GPU 그리기 시간)을 출력하지만, 실제 실험에서는 병렬 처리를 막아 성능을 크게 떨어뜨리므로 사용하지 않습니다.
- `VBLSyncTest.m` 코드는 `Screen('Flip')`과 `Screen('DrawingFinished')`의 정석 사용 예제이므로 실험 스크립트 작성 시 참고하면 좋습니다.

---
<sub>출처: [psychtoolbox.org/docs/VBLSyncTest](https://psychtoolbox.org/docs/VBLSyncTest) · 확인: 2026-12-25 · 관련: [Screen('Flip')](../Screen/Flip.md), [Screen('DrawingFinished')](../Screen/DrawingFinished.md), [Screen('GetFlipInterval')](../Screen/GetFlipInterval.md), [PerceptualVBLSyncTest](PerceptualVBLSyncTest.md), [SyncTrouble](../SyncTrouble.md)</sub>
