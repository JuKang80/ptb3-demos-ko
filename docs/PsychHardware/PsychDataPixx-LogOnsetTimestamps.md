# PsychDataPixx('LogOnsetTimestamps') — 자극 시작 시점 타임스탬프 기록 모드

시각 자극 시작 시점(onset) 타임스탬프 수집 모드를 조회하고 변경합니다.

## 자주 쓰는 예시

```matlab
oldMode = PsychDataPixx('LogOnsetTimestamps', 2);   % 모든 Flip 타임스탬프 기록 시작
Screen('Flip', window);
PsychDataPixx('LogOnsetTimestamps', 0);             % 기록 중단
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 기록 모드(`0`=끄기, `1`=다음 `Flip`·`AsyncFlipBegin` 1회만 기록 후 자동 중지, `2`=`0`·`1`로 바꿀 때까지 모든 Flip 기록) | 필수 |
| `oldmode` *(반환)* | 변경 전 타임스탬프 기록 모드(기본값 `0`) | — |

## 주의할 점

- 타임스탬프 수집을 켜면 Flip 호출마다 보통 최대 2~3ms의 추가 처리 시간이 발생하므로 기본값은 꺼짐(`0`)입니다.
- 내부 버퍼에 쌓인 기록은 `PsychDataPixx('GetLastOnsetTimestamp')`나 `PsychDataPixx('GetTimestampLog', 1)`로 읽어 옵니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('GetLastOnsetTimestamp')](PsychDataPixx-GetLastOnsetTimestamp.md), [PsychDataPixx('GetTimestampLog')](PsychDataPixx-GetTimestampLog.md), [PsychDataPixx('ClearTimestampLog')](PsychDataPixx-ClearTimestampLog.md)</sub>
