# GraphicsDisplaySyncAcrossDualHeadsTestLinux — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTestLinux
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GraphicsDisplaySyncAcrossDualHeadsTestLinux — Linux 듀얼 헤드 동기화 테스트](../../docs/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTestLinux.md)

---

##### > Psychtoolbox > PsychTests

```matlab
GraphicsDisplaySyncAcrossDualHeadsTestLinux([screenids][, nrtrials=6000][, syncmethod=0])
```

화면 `'screenids'`에 있는 처음 두 디스플레이 헤드의 스캔아웃/주사 주기 간 동기성(synchronizity)을 테스트합니다. `'screenids'`를 생략하면 최대 ID를 가진 화면의 두 헤드를 테스트합니다. 약 1 ms의 샘플링 간격으로 `'nrtrial'`회의 샘플 패스를 수행합니다. `'nrtrials'`의 기본값은 `6000` 샘플입니다.

각 샘플은 각 디스플레이 헤드의 현재 래스터 빔 위치(rasterbeam position)를 조회하는 것으로 구성됩니다. 마지막에는 비교를 위해 두 헤드의 샘플을 서로 대응시켜 그래프로 그립니다. Intel 그래픽스, RaspberryPi, 또는 DCN 디스플레이 엔진을 탑재한 최신 AMD GPU처럼 빔 위치 조회를 지원하지 않는 그래픽 카드에서는 대신 `vblank` 종료 시점의 타임스탬프를 수집해 서로 비교하도록 그래프로 그립니다. 이 경우 `'nrtrials'`를 생략하면 기본 실행 시간은 약 10초입니다.

DCE 디스플레이 엔진을 탑재한 구형 AMD GPU(AMD Radeon Vega 및 이전 세대)에서는 다음이 적용됩니다:

선택적 매개변수 `'syncmethod'`를 `1`로 설정하면, 현재 구성에 맞게 `'ScreenToHead'` 매핑(`Screen('Preference', 'ScreenToHead', ...)` 참고)이 올바르게 설정되어 있다는 전제하에 AMD 그래픽 카드의 모든 디스플레이 헤드를 동기화하려고 시도합니다. 단일 X-Screen 구성에서는 항상 올바르게 설정되어 있는 반면, 다중 X-Screen 구성에서는 조정이 필요한 경우가 많습니다.

비-AMD 그래픽 카드용 `'syncmethod'` `2`도 구현되어 있지만, 이 구현은 너무 실험적이어서 실제로는 처참하게 실패할 것이 확실하므로 굳이 시도할 필요가 없습니다.

그래프를 해석하는 방법은 명령 창에 출력되는 도움말 텍스트에 안내되어 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTestLinux.m`
