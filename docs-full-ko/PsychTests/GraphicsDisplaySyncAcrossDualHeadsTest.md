# GraphicsDisplaySyncAcrossDualHeadsTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GraphicsDisplaySyncAcrossDualHeadsTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GraphicsDisplaySyncAcrossDualHeadsTest — 두 디스플레이 헤드 간 동기화 테스트](../../docs/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
GraphicsDisplaySyncAcrossDualHeadsTest([screenids] [, nrtrials=6000] [, driftsync=0])
```

서로 다른 두 디스플레이 헤드 `'screenids(1)'`과 `'screenids(2)'`의 스캔아웃/주사 주기 간 동기성(synchronizity)을 테스트합니다. `'screenids'`를 생략하면 최대 ID를 가진 두 헤드를 테스트합니다. 약 1 ms의 샘플링 간격으로 `'nrtrial'`회의 샘플 패스를 수행합니다. `'nrtrials'`의 기본값은 `6000` 샘플입니다.

각 샘플은 각 디스플레이 헤드의 현재 래스터 빔 위치(rasterbeam position)와 마지막 `VBL` 인터럽트 타임스탬프를 조회하는 것으로 구성됩니다. 마지막에는 두 헤드의 샘플을 서로 대응시켜 그래프로 그리고 비교합니다.

그래프를 해석하는 방법은 MATLAB 프롬프트에 출력되는 도움말 텍스트에 안내되어 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/GraphicsDisplaySyncAcrossDualHeadsTest.m`
