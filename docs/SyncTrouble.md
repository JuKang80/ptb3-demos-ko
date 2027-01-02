# SyncTrouble — 동기화 문제의 원인과 해결

`Screen('OpenWindow')` 실행 시 발생하는 `SYNCHRONIZATION FAILURE` 오류의 배경과 VBL 동기화 검사 기준, 그리고 운영체제·드라이버별 해결 체크리스트를 안내하는 문서입니다.

## 자주 쓰는 예시

```matlab
% 개발·디버깅 환경에서만 임시로 동기화 검사를 건너뜀 (실제 실험에서는 사용 금지)
Screen('Preference', 'SkipSyncTests', 1);
[window, windowRect] = Screen('OpenWindow', max(Screen('Screens')));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(안내 문서)* | `help SyncTrouble`로 콘솔에서 직접 확인하는 동기화 문제 해결 가이드 | — |

## 주의할 점

- `OpenWindow`는 백버퍼·프론트버퍼 스왑이 VBL 구간에 1 µs 미만 오차로 동기화되는지 검증합니다(각 샘플 4~40 ms, OS 보고 주사율 ±20% 이내, 유효 샘플 50개 이상, 평균 표준편차 200 µs 미만, 5초 제한 최대 3회 재시도).
- 연구 수준의 정확한 타이밍을 얻으려면 불투명 전체화면 창을 주 디스플레이에서 실행해야 하며, 그래픽 드라이버의 버퍼 스왑 동기화를 애플리케이션 제어로 두고 트리플 버퍼링은 끕니다.
- Windows에서는 자극 창이 키보드 포커스를 잃으면 타이밍이 크게 깨지며, 일시적 오류는 MATLAB/Octave 재시작·재부팅 또는 그래픽 드라이버 업데이트로 해결되는 경우가 많습니다.

---
<sub>출처: [psychtoolbox.org/docs/SyncTrouble](https://psychtoolbox.org/docs/SyncTrouble) · 확인: 2026-12-22 · 관련: [Overview](Overview.md), [OpenWindow](Screen/OpenWindow.md), [Flip](Screen/Flip.md), [PsychImaging](PsychImaging.md)</sub>
