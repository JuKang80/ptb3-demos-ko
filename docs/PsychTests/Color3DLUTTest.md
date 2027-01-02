# Color3DLUTTest — 3D CLUT 색 보정 테스트·데모

> 📘 원문 번역본: [Color3DLUTTest — 원문 충실 번역](../../docs-full-ko/PsychTests/Color3DLUTTest.md)

Psychtoolbox 이미징 파이프라인의 3D CLUT 색 보정 사용법을 시연하고, CLUT 크기·해상도 축소에 따른 색 변환 정밀도 변화를 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
Color3DLUTTest;  % 인자 없이 실행 후 아무 키나 눌러 단계별 테스트 진행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 실행하며 키 입력으로 다음 테스트·데모로 전환 | — |

## 주의할 점

- `PsychImaging`의 `'DisplayColorCorrection'` / `'LookupTable3D'` 파이프라인을 사용하며, 마지막 단계에서 CLUT 크기별 색 변환 오차를 측정합니다.
- 아무 키나 눌러 각 테스트와 데모 단계를 순서대로 진행합니다. 파일 위치는 `Psychtoolbox/PsychTests/Color3DLUTTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/Color3DLUTTest](https://psychtoolbox.org/docs/Color3DLUTTest) · 확인: 2026-12-25 · 관련: [CLUTMappingBugTest](CLUTMappingBugTest.md), [PsychColorCorrection](../PsychGLImageProcessing/PsychColorCorrection.md), [PsychImaging](../PsychImaging.md)</sub>
