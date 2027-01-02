# Eyelink('GetQueuedData') — 링크 큐의 샘플·이벤트 일괄 추출

> 📘 원문 번역본: [Eyelink('GetQueuedData') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-GetQueuedData.md)

EyeLink 링크 큐에 쌓인 모든 샘플과 이벤트를 열 단위 double 행렬로 한꺼번에 꺼냅니다.

## 자주 쓰는 예시

```matlab
[samples, events, drained] = Eyelink('GetQueuedData');               % 일반 샘플·이벤트 일괄 조회
[samples, events, drained] = Eyelink('GetQueuedData', el.LEFT_EYE);  % 원시(raw) 필드 포함 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `eye` | 원시(raw) 필드를 추가할 대상 눈(`EyelinkInitDefaults`의 `LEFT_EYE` 또는 `RIGHT_EYE`) | raw 필드 미포함(31행) |
| `samples` *(반환)* | 각 열이 샘플, 각 행이 필드인 double 행렬(기본 31행, raw 포함 시 48행) | — |
| `events` *(반환)* | 각 열이 이벤트, 각 행이 필드인 double 행렬(30행) | — |
| `drained` *(반환)* | 큐가 완전히 비워졌는지 여부(`0`이면 추가 호출 필요) | — |

## 주의할 점

- 큐를 충분히 자주 비우지 않으면 가장 오래된 항목이 `LOSTDATAEVENT`로 대체되고 나머지 필드가 `MISSING_DATA`로 채워집니다.
- `samples` 1~31행은 시각(ms)·유형·플래그·좌/우 동공 중심·HEADREF·동공 크기·시선 픽셀 좌표·각도 해상도·status·input·버튼·헤드트래커 데이터를, `events` 1~30행은 유효 시각·유형·read·eye·시작/종료 시각·HEADREF/디스플레이 시선 위치·동공 크기·평균/최고 속도·각도 해상도·status를 담습니다.
- `eye`를 지정해 32~48행 raw 필드를 받으려면 EyeLink 1000에서 `link_sample_data`와 `inputword_is_window = ON` 설정이 필요하며, SR-Research의 공식 보장 기능이 아니므로 장비별 동작을 확인해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-GetQueuedData](https://psychtoolbox.org/docs/Eyelink-GetQueuedData) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('GetFloatDataRaw')](Eyelink-GetFloatDataRaw.md)</sub>
