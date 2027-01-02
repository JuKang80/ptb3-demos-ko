# MonoImageToSRGBTest — 흑백 이미지의 sRGB 컬러 변환 테스트

> 📘 원문 번역본: [MonoImageToSRGBTest — 원문 충실 번역](../../docs-full-ko/PsychTests/MonoImageToSRGBTest.md)

흑백(monochrome) 이미지를 지정한 색도(chromaticity)의 sRGB 컬러 이미지로 변환하는 `MonoImageToSRGB` 루틴의 동작을 시각적으로 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
MonoImageToSRGBTest;  % 테스트 흑백 이미지를 sRGB로 변환해 원본과 나란히 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 스크립트 시작 시 `clear; close all;`을 호출해 작업 공간 변수와 열려 있는 그림 창을 모두 초기화하므로, 저장하지 않은 작업이 있을 때 주의합니다.
- `PsychDemos/konijntjes1024x768gray.jpg` 샘플 이미지와 `MonoImageToSRGB` 함수가 MATLAB 경로에 있어야 정상 실행됩니다.
- 파일 위치는 `Psychtoolbox/PsychTests/MonoImageToSRGBTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MonoImageToSRGBTest](https://psychtoolbox.org/docs/MonoImageToSRGBTest) · 확인: 2026-12-26 · 관련: [LabLuvTest](LabLuvTest.md), [Color3DLUTTest](Color3DLUTTest.md)</sub>
