# PsychGPURasterizerOffsets — GPU 공간 배치 오차 검사

> 📘 원문 번역본: [PsychGPURasterizerOffsets — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychGPURasterizerOffsets.md)

GPU가 OpenGL 래스터·정점 그리기 명령을 지정한 픽셀 위치에 정확히 배치하는지 검사하고, 오차가 있으면 경고를 출력하며 교정 오프셋을 반환합니다.

## 자주 쓰는 예시

```matlab
[rpfx, rpfy, rpix, rpiy, vix, viy, vfx, vfy] = PsychGPURasterizerOffsets(window, 'MyDriver');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 검사를 수행할 열린 온스크린 창 핸들 | 필수 |
| `drivername` | 경고·진단 메시지 앞에 표시할 드라이버 이름 문자열 | 필수 |
| `rpfx`, `rpfy`, `rpix`, `rpiy` *(반환)* | `glRasterPos2f()` / `glRasterPos2i()` 위치 오차 `(x, y)` 오프셋 | — |
| `vix`, `viy`, `vfx`, `vfy` *(반환)* | `glVertex2i()` / `glVertex2f()` 위치 오차 `(x, y)` 오프셋 | — |

## 주의할 점

- 드라이버 부정확성을 실제로 보정할 때는 반환된 각 `(x, y)` 오프셋 값의 부호를 반대로(`-offset`) 적용해야 합니다.
- 위치 지정 방식마다 따로 측정하므로 `glRasterPos`와 `glVertex`의 정수·실수형 간에 서로 다른 오프셋이 보고될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychGPURasterizerOffsets](https://psychtoolbox.org/docs/PsychGPURasterizerOffsets) · 확인: 2026-12-23 · 관련: [PsychGPUTestAndTweakGammaTables](PsychGPUTestAndTweakGammaTables.md), [PsychHardware](PsychHardware.md)</sub>
