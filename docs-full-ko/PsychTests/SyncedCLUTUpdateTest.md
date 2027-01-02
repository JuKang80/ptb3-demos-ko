# SyncedCLUTUpdateTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SyncedCLUTUpdateTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SyncedCLUTUpdateTest — CLUT 업데이트 VBL 동기화 테스트](../../docs/PsychTests/SyncedCLUTUpdateTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
SyncedCLUTUpdateTest([synced=1])
```

하드웨어 감마 테이블 업데이트와 수직 리프레시 및 `Screen('Flip')` 간의 동기화를 육안으로 점검하는 지각 테스트입니다.

`Screen('LoadNormalizedGammaTable')` 명령은 선택적 매개변수 `'loadOnNextFlip'`을 제공합니다. 이를 `1`로 설정하면, Psychtoolbox는 지정된 감마 테이블의 업로드를 다음 `Screen('Flip')` 명령 실행 시점까지 지연하도록 요청받습니다. 즉, 백 버퍼와 프런트 버퍼의 스왑과 감마 테이블 업데이트가 서로 및 수직 귀선과 동기화되어 동시에 일어나야 합니다.

이 테스트를 통해 해당 메커니즘의 정확성을 지각적으로 확인할 수 있습니다. 루프 안에서 두 가지 자극을 번갈아 표시합니다. 첫째는 0~255 범위의 회색 계조 램프를 *절반* 강도 범위(0~0.5)의 하드웨어 LUT와 함께 표시하고, 다음 귀선 후에는 *절반* 범위(0~128)의 회색 계조 램프를 *전체* 강도 범위(0~1.0)의 하드웨어 LUT와 함께 표시합니다. 시각 자극(회색 계조 램프)과 대응하는 CLUT의 업데이트가 기대한 대로 `'Flip'` 명령 도중 동일한 수직 귀선에 동기화되어 발생한다면, 절반 강도 자극 + 전체 강도 LUT와 전체 강도 자극 + 절반 강도 LUT가 서로 상쇄되어 깜빡임이 없거나 아주 미미한 절반 강도 회색 램프로 지각되어야 합니다. 반면 CLUT 업데이트와 `Flip`의 동기화가 제대로 동작하지 않으면 자극과 CLUT가 어긋나면서 회색 램프가 강하게 깜빡이는 것이 보입니다.

선택적 매개변수 `synced = 0`을 지정해 비동기 업데이트를 강제하면 동기화 실패 시의 시각적 인상을 쉽게 재현할 수 있습니다.

동기화 업데이트가 동작하더라도, 느린 그래픽 하드웨어가 LUT를 충분히 빠르게 업데이트하지 못해 디스플레이 상단에 약간의 아티팩트가 보일 수 있습니다. 자극 배치 시 해당 디스플레이 영역을 피하거나 더 빠른 그래픽 카드를 구입하십시오. `Priority()` 명령으로 실시간 스케줄링을 활성화하는 것도 도움이 될 수 있습니다.

MS-Windows에서 이 동작 모드를 사용할 경우 자극 시작 타임스탬프의 정확도가 떨어질 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/SyncedCLUTUpdateTest.m`
