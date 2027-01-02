# PsychOpenXR('Verbosity') — 드라이버 메시지 상세도 조회·설정

`PsychOpenXR` 드라이버의 상태·경고·오류 메시지 출력 상세도를 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOpenXR('Verbosity');
PsychOpenXR('Verbosity', 2);   % 오류와 경고만 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newverbosity` | 새 출력 상세도(`0`=조용함, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 설정 조회만 수행 |
| `oldverbosity` *(반환)* | 변경 전 현재 출력 상세도 | — |

## 주의할 점

- 문제 진단 시에만 `3`~`4`로 높이고, 일반 실험에서는 경고·오류를 확인할 수 있도록 `2` 이상을 유지하는 편이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXRCore('Verbosity')](PsychOpenXRCore-Verbosity.md)</sub>
