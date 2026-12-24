# PredictVisualOnsetForTime

- **원문 URL**: https://psychtoolbox.org/docs/PredictVisualOnsetForTime
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `PredictVisualOnsetForTime` 문서 전체 요약·재구성 (호출 시그니처, `window`·`when`·`refreshinterval` 인자, `Screen('Flip')`의 디스플레이 갱신 주기 동기화 반영 원리, 타 감각 양식 동기화 활용 예, 렌더링 마감 누락 한계, 환경별 예측 정확도). 단, `when`에 `0` 또는 과거 시각을 전달했을 때의 동작, 최초 `Flip` 이전 호출 동작, 가변 주사율(VRR) 및 최신 macOS 환경에서의 정확도는 원문 미기재(`미확인`).

## 개요

`PredictVisualOnsetForTime`은 `Screen('Flip', window, when)`에 `when` 인자로 넘길 목표 시각을 실제 Flip된 자극의 예상 **자극 시작 시점**(`tonset`)으로 변환해 예측하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/PredictVisualOnsetForTime.m`)

```matlab
tonset = PredictVisualOnsetForTime(window, when [, refreshinterval])
```

- 원문 그대로 `Screen('Flip', window, when);`에 전달할 특정 요청 시각 `'when'`을 Flip된 자극의 추정 **자극 시작 시점**에 대응시킵니다.
  - **[역주]** 원문 문장 중간의 `Screen('Flip', window, when);`과 다음 문단의 `Screen('GetFlipInterval', window);`에 불필요한 세미콜론(`;`)이 포함되어 있습니다.

## 인자 및 반환값

| 항목 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `window` | 입력 (필수) | — | 대상 **온스크린 창** 핸들 |
| `when` | 입력 (필수) | — | `Screen('Flip', window, when)`에 전달할 목표 시각 |
| `refreshinterval` | 입력 (선택) | `Screen('GetFlipInterval', window)` 반환값 | 계산에 사용할 화면 갱신 간격(직접 지정해 기본값 덮어쓰기 가능) |
| `tonset` | 출력 | — | 예측된 실제 시각 **자극 시작 시점** |

## 동작 원리 및 활용

- **디스플레이 갱신 주기 동기화**: `Screen('Flip')`은 요청한 `when` 시각에 정확히 자극을 표시하지 않고, 모니터의 **주사율(refresh rate)**에 따른 화면 갱신 주기에 **자극 시작 시점**을 동기화합니다. 즉 `when`과 같거나 그 이후인 가장 가까운 **수직 귀선(vertical retrace)** 소거 구간(원문: vertical blanking interval)의 시작 시점까지 대기합니다. `PredictVisualOnsetForTime`은 이러한 동기화를 반영해 실제 **자극 시작 시점**을 예측합니다.
- **타 감각 양식(다중 모달) 동기화**: 예측된 `tonset`을 이용해 다른 감각 자극을 시각 **자극 시작 시점**에 맞출 수 있습니다. 예를 들어 사운드 드라이버 `PsychPortAudio`에 `tonset`을 소리 시작 마감 시각(sound onset deadline)으로 넘겨 청각 자극과 시각 **자극 시작 시점**을 동기화할 수 있습니다.
- **복잡한 자극의 마감 누락 한계**: 자극이 너무 복잡해 `when` 시각까지 그리기를 끝내지 못하면 `Screen('Flip')`이 마감 시한(deadline)을 놓치게 되며, 이 경우 `PredictVisualOnsetForTime`의 예측값도 틀리게 됩니다.
- **[역주]** 원문에 다음과 같은 표기·어법 특이점이 있습니다: (1) `"ie,"`는 표준 약어 `i.e.,`에서 마침표가 누락되었습니다. (2) `"synch"`는 비공식 축약어로 `sync` 또는 `synchronize`가 표준입니다. (3) `"finished with drawing until 'when'"`은 마감 시한을 뜻하므로 `by 'when'`이 자연스럽습니다.

## 예측 정확도

| 시스템 환경 | 예측 정확도 | 비고 |
|---|---|---|
| Linux + FOSS 그래픽 드라이버 (Intel, AMD, NVIDIA 하드웨어 및 일부 전용 SoC) | 수 마이크로초(low usecs) 수준 | 가장 높은 정밀도 |
| 빔 위치 조회(beamposition queries)를 지원하는 기타 시스템 | `200 µs`(200 microseconds) 미만 오차 | — |
| 빔 위치 조회를 지원하지 않는 시스템 | 최악의 경우 최대 `1 ms` 오차 | **수직 귀선(vertical retrace)** 소거 구간의 지속 시간을 측정·보정할 수 없어 예측 시각이 실제보다 약간 이르게(too early) 산출됨 |

- **[역주]** 원문의 `"NVidia"`, `"SoC's"`, `"usecs"`는 각각 공식 기업명 `NVIDIA`(불필요한 문서 내부 링크 포함), 복수형 `SoCs`(아포스트로피 오용), 표준 단위 표기 `µs` 또는 `microseconds`가 적절합니다.

## 원문 미확인 사항

- `when`에 `0` 또는 이미 지난 과거 시각을 전달했을 때의 반환 동작: `미확인`
- 대상 창에서 `Screen('Flip')`이 한 번도 호출되지 않은 초기 상태에서의 예측 가능 여부: `미확인`
- `refreshinterval` 인자의 단위 명시 여부(`GetFlipInterval` 반환값을 기본으로 사용하나 초 단위 문구는 원문 직접 미기재): `미확인`
- 가변 주사율(VRR) 디스플레이 및 최신 macOS 환경에서의 예측 정확도: `미확인`

## 관련 함수

- `Screen('Flip')`, `Screen('GetFlipInterval')`, `PsychPortAudio` (원문 본문 언급 기준; 별도 `See also` 섹션 없음)
