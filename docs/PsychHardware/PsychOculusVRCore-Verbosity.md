# PsychOculusVRCore('Verbosity') — 저수준 드라이버 디버그 출력 수준 설정

`PsychOculusVRCore` MEX 드라이버의 디버그 메시지 출력 상세 수준을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOculusVRCore('Verbosity', 4);   % 디버그 로그 출력
PsychOculusVRCore('Verbosity', oldVerbosity);       % 이전 수준 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `verbosity` | 새 상세 수준 (`0`=무출력, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 수준만 조회 |
| `oldVerbosity` *(반환)* | 변경 전 상세 수준 | — |

## 주의할 점

- 실시간 실험 중에는 콘솔 출력 지연을 피하기 위해 `0`~`2` 수준을 유지하고, 진단 시에만 `4`로 높입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-Verbosity](https://psychtoolbox.org/docs/PsychOculusVRCore-Verbosity) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVR('Verbosity')](PsychOculusVR-Verbosity.md)</sub>
