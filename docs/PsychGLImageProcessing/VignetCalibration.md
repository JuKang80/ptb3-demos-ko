# VignetCalibration — 디스플레이 비네팅(주변부 휘도 감쇠) 보정 캘리브레이션

> 📘 원문 번역본: [VignetCalibration — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/VignetCalibration.md)

화면 주변부가 어두워지는 비네팅(vignetting) 휘도 불균일을 가우시안 또는 지수 함수로 근사해 대화형으로 보정하고, 픽셀별 게인 행렬 캘리브레이션 파일을 저장합니다.

## 자주 쓰는 예시

```matlab
% 기본 경로에 비네팅 보정 파일 생성
s = VignetCalibration();
% 파일 경로와 대상 디스플레이 번호를 직접 지정해 실행
s = VignetCalibration('my_vignet_calib.mat', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filename` | 게인 행렬과 보정 파라미터를 저장할 파일 경로 | `PsychtoolboxConfigDir('ShadingCalibration')` 기본 파일명 |
| `screenId` | 휘도 비네팅을 보정할 대상 디스플레이 번호 | 단일 모니터 자동 선택 |

반환값 `s`는 보정된 게인 행렬과 파라미터가 담긴 구조체입니다.

## 주의할 점

- 육안만으로는 등휘도(isoluminant) 판단 오차가 크므로, 실제 캘리브레이션 시에는 광도계(photometer)와 함께 측정하는 것이 권장됩니다.
- 조작 키는 `Space`(조정 항목 전환: ① 휘도/함수 유형 ② 가로·세로 폭/기울기 ③ 중심 위치), 방향키(값 조정), `<`/`>`(조정 단위 변경), `Tab`(도움말 표시/숨김), `ESC`(저장 및 종료)입니다.
- 저장된 게인 행렬을 실험에 적용하는 방법은 [VignettingCorrectionDemo](../PsychDemos/VignettingCorrectionDemo.md)와 [PsychColorCorrection](PsychColorCorrection.md)의 `'GainMatrix'` 항목을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/VignetCalibration](https://psychtoolbox.org/docs/VignetCalibration) · 확인: 2026-12-26 · 관련: [VignettingCorrectionDemo](../PsychDemos/VignettingCorrectionDemo.md), [PsychColorCorrection](PsychColorCorrection.md), [PsychImaging](../PsychImaging.md)</sub>
