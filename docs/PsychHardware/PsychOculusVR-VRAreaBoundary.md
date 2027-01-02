# PsychOculusVR('VRAreaBoundary') — VR 플레이 영역 경계 조회 (호환용 무동작)

VR 플레이 영역 경계 표시를 요청하고 경계 좌표를 반환합니다. 클래식 Oculus 드라이버는 경계 시스템을 지원하지 않아 호환용 빈 결과를 반환합니다.

## 자주 쓰는 예시

```matlab
[isVisible, playAreaBounds, outerAreaBounds] = PsychOculusVR('VRAreaBoundary', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `requestVisible` | 경계 표시 요청 (`1`=표시 요청, `0`=미요청; 클래식 드라이버에서는 무시) | 선택 |
| `isVisible`, `playAreaBounds`, `OuterAreaBounds` *(반환)* | 경계 표시 상태(항상 `0`) / 플레이 영역 경계(항상 `[]`) / 외부 영역 경계(항상 `[]`) | — |

## 주의할 점

- 클래식 `PsychOculusVR` 드라이버(DK1·DK2)는 가디언(Guardian) 영역 경계를 지원하지 않으며, 상위 드라이버(`PsychOculusVR1` 등)와의 호환을 위해 항상 `isVisible=0`과 빈 행렬을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR1('VRAreaBoundary')](PsychOculusVR1-VRAreaBoundary.md)</sub>
