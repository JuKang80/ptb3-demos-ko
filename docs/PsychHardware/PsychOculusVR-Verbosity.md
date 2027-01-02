# PsychOculusVR('Verbosity') — 드라이버 메시지 출력 수준 조회·설정

`PsychOculusVR` 드라이버의 상태·경고·오류·디버그 메시지 출력 상세 수준을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOculusVR('Verbosity', 4);   % 디버그 수준 로그 활성화
% 작업 완료 후 복원
PsychOculusVR('Verbosity', oldVerbosity);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newverbosity` | 새 출력 수준 (`0`=무출력, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 수준만 조회 |
| `oldverbosity` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 문제 진단 시 `4`(디버그)로 높여 상세 로그를 확인한 뒤, 실험 실행 중에는 콘솔 지연을 막기 위해 이전 값이나 `1`~`2`로 낮추는 것이 좋습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVRCore('Verbosity')](PsychOculusVRCore-Verbosity.md)</sub>
