# PsychOculusVRCore('LatencyTester') — Rift DK2 내장 지연 테스터 구동·조회

> 📘 원문 번역본: [PsychOculusVRCore('LatencyTester') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-LatencyTester.md)

Oculus Rift DK2에 내장된 광학 지연 테스터(Latency Tester)의 테스트 색상을 얻거나 최근 지연 측정 결과를 조회합니다.

## 자주 쓰는 예시

```matlab
testColor = PsychOculusVRCore('LatencyTester', oculusPtr, 0);   % [r, g, b] (0~255)
latency = PsychOculusVRCore('LatencyTester', oculusPtr, 1);     % 5개 지연 지표(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus Rift DK2 장치 핸들 | 필수 |
| `cmd` | 명령 코드 (`0`=다음 테스트 색상 `[r, g, b]` 조회, `1`=최근 지연 측정 5요소 벡터 조회) | 필수 |
| `result` *(반환)* | `[r, g, b]` 또는 `[LatencyRender, LatencyTimewarp, LatencyPostPresent, ErrorRender, ErrorTimewarp]`(초 단위; 실행 불가 시 `[]`) | — |

## 주의할 점

- `cmd=1`의 5개 성분은 각각 IMU→스캔아웃 렌더 지연, 타임워프 지연, Vsync→스캔아웃 평균 지연, 렌더 예측 오차, 타임워프 예측 오차(모두 초 단위)입니다.
- 지연 테스터 명령을 수행할 수 없는 상태에서는 빈 행렬 `[]`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-LatencyTester](https://psychtoolbox.org/docs/PsychOculusVRCore-LatencyTester) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('StartRender')](PsychOculusVRCore-StartRender.md)</sub>
