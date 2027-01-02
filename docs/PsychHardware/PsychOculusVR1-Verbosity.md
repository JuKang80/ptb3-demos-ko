# PsychOculusVR1('Verbosity') — 드라이버 메시지 출력 수준 조회·설정

`PsychOculusVR1` 드라이버의 상태·경고·오류·디버그 메시지 출력 상세 수준을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOculusVR1('Verbosity', 4);   % 디버그 로그 활성화
PsychOculusVR1('Verbosity', oldVerbosity);        % 원래 수준 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newverbosity` | 새 출력 수준 (`0`=무출력, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 수준만 조회 |
| `oldverbosity` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 디버깅이 끝나면 콘솔 출력 오버헤드를 줄이기 위해 이전 값이나 `1`~`2`로 되돌리는 것이 좋습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR('Verbosity')](PsychOculusVR-Verbosity.md)</sub>
