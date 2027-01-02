# Eyelink('Stoprecording') — 시선 데이터 기록 중단

진행 중인 EyeLink 시선 데이터 기록과 실시간 데이터 취득을 중단합니다.

## 자주 쓰는 예시

```matlab
WaitSecs(0.1);
Eyelink('Stoprecording');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 진행 중인 트래커 기록과 링크 데이터 취득을 중단 | — |

## 주의할 점

- 시행 종료 직후 마지막 샘플이 EDF 파일에 안전하게 기록되도록 `WaitSecs(0.1)` 정도 여유를 둔 뒤 호출합니다.
- 공식 명령 이름은 소문자 `r`을 쓰는 `'Stoprecording'`으로 표기합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink](https://psychtoolbox.org/docs/Eyelink) · 확인: 2026-12-25 · 관련: [Eyelink](Eyelink.md), [Eyelink('StartRecording')](Eyelink-StartRecording.md), [Eyelink('CheckRecording')](Eyelink-CheckRecording.md), [Eyelink('SetOfflineMode')](Eyelink-SetOfflineMode.md)</sub>
