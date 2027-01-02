# DisplayUndistortionHalfCylinder — 반원통·구면 스크린 투사용 대화형 왜곡 보정

> 📘 원문 번역본: [DisplayUndistortionHalfCylinder — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionHalfCylinder.md)

평면 이미지를 반원통(half-cylinder) 또는 구면(sphere) 스크린에 투사할 때 발생하는 기하학 왜곡을 대화형으로 보정해 캘리브레이션 파일을 생성합니다.

## 자주 쓰는 예시

```matlab
% 반원통·구면 투사용 캘리브레이션 도구 실행
DisplayUndistortionHalfCylinder('cylinder_calib.mat', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `calibfilename` | 보정 설정을 저장할 파일 경로 | 자동 생성 기본 파일명 |
| `screenid` | 보정 격자를 띄울 대상 디스플레이 번호 | 자동 선택 |

## 주의할 점

- 공식 문서에 명시된 대로 아직 완전히 구현·검증되지 않은 실험적 기능이므로, 실제 실험에 쓰기 전에 보정 결과를 반드시 직접 검증해야 합니다.
- 조작 키는 `r`(회전각), `t`(출력 이동), `o`(출력 크기), `i`(입력 크기), `w`(구면 곡률 보정용 투사 폭, cm), `b`(구면 반지름) 선택 후 방향키로 값을 조절하며, `s`로 저장하고 `ESC`로 종료합니다(`s`를 누르지 않고 `ESC`를 누르면 변경 사항이 버려집니다).
- 구면 재매핑 계수(`roff`, `rpow`)의 자세한 수식은 `edit SphereProjectionShader.frag.txt`에서 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionHalfCylinder](https://psychtoolbox.org/docs/DisplayUndistortionHalfCylinder) · 확인: 2026-12-26 · 관련: [DisplayUndistortionSphere](DisplayUndistortionSphere.md), [CreateDisplayWarp](CreateDisplayWarp.md), [PsychImaging](../PsychImaging.md)</sub>
