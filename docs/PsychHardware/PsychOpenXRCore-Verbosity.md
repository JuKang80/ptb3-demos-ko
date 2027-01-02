# PsychOpenXRCore('Verbosity') — 드라이버 디버그 출력 수준 조회·설정

`PsychOpenXRCore` 저수준 드라이버의 디버그·경고·오류 메시지 출력 상세도를 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldVerbosity = PsychOpenXRCore('Verbosity');
PsychOpenXRCore('Verbosity', 2);   % 오류와 경고만 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `verbosity` | 새 출력 수준(`0`=조용함, `1`=오류만, `2`=경고, `3`=정보, `4`=디버그) | 현재 설정 조회만 수행 |
| `oldVerbosity` *(반환)* | 변경 전 출력 수준 | — |

## 주의할 점

- 일반 실행에서는 오류와 경고를 확인할 수 있도록 `2` 이상을 유지하고, 상세 진단이 필요할 때만 `3`~`4`로 높입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Verbosity](https://psychtoolbox.org/docs/PsychOpenXRCore-Verbosity) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXR('Verbosity')](PsychOpenXR-Verbosity.md)</sub>
