# PsychOpenHMDVR('Verbosity') — 드라이버 메시지 출력 수준 조회·설정

`PsychOpenHMDVR` 드라이버의 상태·경고·오류·디버그 메시지 출력 상세 수준을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOpenHMDVR('Verbosity', 4);   % 디버그 로그 활성화
PsychOpenHMDVR('Verbosity', oldVerbosity);       % 이전 수준 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newverbosity` | 새 출력 수준 (`0`=무출력, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 수준만 조회 |
| `oldverbosity` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 디버깅 시 `4`로 높여 상세 로그를 확인하고, 실험 본 실행 시에는 콘솔 출력 지연을 줄이기 위해 `0`~`2`로 낮춥니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVRCore('Verbosity')](PsychOpenHMDVRCore-Verbosity.md)</sub>
