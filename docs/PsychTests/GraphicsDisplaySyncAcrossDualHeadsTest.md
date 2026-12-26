# GraphicsDisplaySyncAcrossDualHeadsTest — 두 디스플레이 헤드 간 동기화 테스트

- 원문: https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
GraphicsDisplaySyncAcrossDualHeadsTest([screenids] [, nrtrials=6000] [, driftsync=0])
```

두 디스플레이 헤드 `screenids(1)`과 `screenids(2)`의 스캔아웃/새로고침 주기 간 동기성을 테스트해요. `screenids`를 생략하면 id가 최대인 두 헤드를 테스트해요. 약 1ms 샘플링 간격으로 샘플 패스를 수행하며, `nrtrials` 기본값은 6000개 샘플이에요.

각 샘플은 각 디스플레이 헤드에서 현재 래스터빔 위치와 마지막 VBL 인터럽트 타임스탬프를 조회하는 것으로 이뤄져요. 끝에서는 두 헤드의 샘플을 서로 대비해 그리고 비교해요.

그림을 해석하는 법은 Matlab 프롬프트의 도움말 텍스트가 알려준다고 해요.

원본 파일은 `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTest.m`이에요.

[역주] 원문은 "synchronizity", 본문에서 "`nrtrial` sample passes", "roughly 1 msecs"로 적어요. synchronicity, nrtrials, milliseconds의 표기예요. `driftsync` 파라미터의 의미는 원문에 설명이 없어 미확인이에요.
