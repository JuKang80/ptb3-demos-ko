# PsychOculusVRCore('EndFrameTiming') — 렌더·제시 사이클 종료 표시

> 📘 원문 번역본: [PsychOculusVRCore('EndFrameTiming') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-EndFrameTiming.md)

지정한 Oculus 장치에서 헤드 트래킹 기반 3D 렌더·제시 사이클의 종료 시점을 런타임에 알립니다.

## 자주 쓰는 예시

```matlab
PsychOculusVRCore('EndFrameTiming', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |

## 주의할 점

- 일반적인 실험 스크립트에서는 직접 호출할 필요가 없으며 `Screen('Flip')`이 적절한 시점에 자동으로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-EndFrameTiming](https://psychtoolbox.org/docs/PsychOculusVRCore-EndFrameTiming) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('StartRender')](PsychOculusVRCore-StartRender.md)</sub>
