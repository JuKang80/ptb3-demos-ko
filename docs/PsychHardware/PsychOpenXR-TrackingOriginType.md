# PsychOpenXR('TrackingOriginType') — 트래킹 원점 유형 조회·설정

OpenXR 장치의 트래킹 원점 기준을 눈 높이(`0`) 또는 바닥 높이(`1`)로 조회하거나 변경하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldType = PsychOpenXR('TrackingOriginType', hmd, 1);  % 바닥 높이 기준으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `newType` | 새 트래킹 원점 유형(`0`=눈/장치 높이, `1`=바닥 높이) | 현재 유형만 조회 |

## 주의할 점

- 눈 높이와 바닥 높이 기준은 센서 캘리브레이션 과정에서 시스템이 결정하며, OpenXR 런타임의 GUI 제어 앱에서 보정할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('PrepareRender')](PsychOpenXR-PrepareRender.md)</sub>
