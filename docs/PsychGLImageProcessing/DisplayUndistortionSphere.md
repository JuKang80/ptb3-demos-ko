# DisplayUndistortionSphere — 구면 스크린 투사용 왜곡 보정 래퍼

> 📘 원문 번역본: [DisplayUndistortionSphere — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionSphere.md)

구면(sphere) 또는 반구면 투사 스크린의 기하학 왜곡 보정 파일을 만들기 위해 내부적으로 `DisplayUndistortionHalfCylinder()`를 호출하는 래퍼 함수입니다.

## 자주 쓰는 예시

```matlab
% 인자를 DisplayUndistortionHalfCylinder()로 그대로 전달해 실행
DisplayUndistortionSphere('sphere_calib.mat', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `varargin` | [DisplayUndistortionHalfCylinder](DisplayUndistortionHalfCylinder.md)에 그대로 전달할 선택 인자 (`calibfilename`, `screenid`) | 기본값 사용 |

## 주의할 점

- 아직 완전히 구현되지 않은 실험적 기능이므로 기대한 대로 동작하지 않을 수 있습니다.
- 실제 보정 작업은 모두 [DisplayUndistortionHalfCylinder](DisplayUndistortionHalfCylinder.md)가 수행하며, 호출 시 안내에 따라 구면 보정 옵션을 선택해 진행합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionSphere](https://psychtoolbox.org/docs/DisplayUndistortionSphere) · 확인: 2026-12-26 · 관련: [DisplayUndistortionHalfCylinder](DisplayUndistortionHalfCylinder.md), [CreateDisplayWarp](CreateDisplayWarp.md)</sub>
