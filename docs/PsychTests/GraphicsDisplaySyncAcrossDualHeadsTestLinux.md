# GraphicsDisplaySyncAcrossDualHeadsTestLinux — 두 디스플레이 헤드 간 동기화 테스트(Linux)

- 원문: https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTestLinux
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
GraphicsDisplaySyncAcrossDualHeadsTestLinux([screenids][, nrtrials=6000][, syncmethod=0])
```

화면 `screenids`에 있는 처음 두 디스플레이 헤드의 스캔아웃/새로고침 주기 간 동기성을 테스트해요. `screenids`를 생략하면 id가 최대인 화면의 두 헤드를 테스트해요. 약 1ms 샘플링 간격으로 샘플 패스를 수행하며, `nrtrials` 기본값은 6000개 샘플이에요.

각 샘플은 각 디스플레이 헤드에서 현재 래스터빔 위치를 조회하는 것으로 이뤄져요. 끝에서는 두 헤드의 샘플을 비교를 위해 서로 대비해 그려요. Intel 그래픽, RaspberryPi, DCN 디스플레이 엔진이 있는 현대 AMD GPU처럼 빔 위치 조회 지원이 없는 그래픽 카드에서는 대신 vblank 종료 타임스탬프를 수집해 비교를 위해 서로 대비해 그려요. 이 경우 `nrtrials`를 생략하면 기본 지속 시간은 대략 10초 실행 시간이에요.

DCE 디스플레이 엔진이 있는 구형 AMD GPU(AMD Radeon Vega 및 이전)에서는 다음이 적용돼요.

선택 파라미터 `syncmethod`를 1로 설정하면, 'ScreenToHead' 매핑(`Screen('Preference','ScreenToHead',…)` 참조)이 해당 구성에 맞게 제대로 설정돼 있는 경우 AMD 그래픽 카드의 모든 디스플레이 헤드를 동기화하려 해요. 단일 x-screen 구성에서는 항상 그렇지만, 다중 x-screen 구성에서는 조정이 자주 필요해요.

`syncmethod` 2는 AMD가 아닌 그래픽 카드용으로도 구현돼 있지만, 이 구현은 너무 실험적이라 실제로는 처참히 실패할 게 보장되므로 시도하지 말라고 해요.

그림을 해석하는 법은 명령 창에 출력되는 도움말 텍스트가 알려준다고 해요.

원본 파일은 `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTestLinux.m`이에요.

[역주] 원문은 "synchronizity", 본문에서 "`nrtrial` sample passes", "roughly 1 msecs", "modern AMD gpu's", "older AMD gpu's"로 적어요. synchronicity, nrtrials, milliseconds, GPUs의 표기예요.
