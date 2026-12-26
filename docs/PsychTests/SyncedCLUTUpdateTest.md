# SyncedCLUTUpdateTest — CLUT 업데이트 수직 귀선 동기화 테스트

- 원문: https://psychtoolbox.org/docs/SyncedCLUTUpdateTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
SyncedCLUTUpdateTest([synced=1])
```

하드웨어 감마 테이블 업데이트가 수직 주사 및 `Screen('Flip')`에 동기화되는지 눈으로 확인하는 테스트예요.

`Screen('LoadNormalizedGammaTable')` 명령에는 선택 파라미터 `loadOnNextFlip`이 있어요. 1로 두면 지정한 감마 테이블 업로드를 다음 `Screen('Flip')` 실행 때까지 미뤄 달라고 Psychtoolbox에 요청해요. 즉 후면·전면 버퍼 스왑과 감마 테이블 업데이트가 서로, 그리고 수직 귀선(vertical retrace)과 동기적으로 일어나야 해요.

이 테스트는 그 메커니즘의 정확성을 지각적으로 확인할 수 있게 해요. 루프에서 두 자극을 번갈아 보여 줘요. 범위 0–255 회색조 램프를 절반 강도 범위 0–0.5 하드웨어 LUT로 표시하고, 다음 귀선 뒤에는 절반 범위 0–128 회색조 램프를 전체 강도 범위 0–1.0 하드웨어 LUT로 표시해요. 시각 자극(회색조 램프)과 대응 CLUT 업데이트가 Flip 명령 중 같은 수직 귀선에서 동기적으로 일어나면 서로 상쇄돼서 깜빡임이 없거나 최소인 절반 강도 회색 램프로 보여요. 동기화가 제대로 안 되면 자극과 CLUT가 맞지 않아 회색 램프가 강하게 깜빡여요. 선택 파라미터 `synced = 0`을 주면 비동기 업데이트를 강제해 동기화 실패 인상을 일부러 만들 수 있어요.

동기 업데이트가 동작해도 느린 그래픽 하드웨어가 LUT를 충분히 빨리 업데이트하지 못해 디스플레이 맨 위에 아티팩트가 보일 수 있어요. 자극에 그 영역을 피하거나 더 빠른 그래픽 카드를 쓰세요. `Priority()` 명령으로 실시간 스케줄링을 켜는 것도 도움이 될 수 있어요. 이 동작 모드에서는 M$-Windows에서 자극 시작 시점 타임스탬프 정확도가 떨어질 수 있어요.

원본 파일은 `Psychtoolbox/PsychTests/SyncedCLUTUpdateTest.m`이에요.

[역주] 원문은 "synchronisation", "graylevel", "M$-Windows"로 적어요. synchronization, gray level의 표기와 Microsoft Windows를 비튼 표기예요.
