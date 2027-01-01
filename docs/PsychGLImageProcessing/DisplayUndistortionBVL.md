# DisplayUndistortionBVL — 3차 다항식 기반 권장 대화형 기하학 왜곡 보정

> 📘 원문 번역본: [DisplayUndistortionBVL — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionBVL.md)

UC Berkeley Banks Vision Lab(BVL)의 2차원 3차 다항식 피팅 방식을 사용해 디스플레이의 기하학 왜곡을 대화형으로 보정하고 캘리브레이션 파일을 생성합니다.

## 자주 쓰는 예시

```matlab
% 기본 격자(37x27)로 새 캘리브레이션 수행
scal = DisplayUndistortionBVL('myBVLCalib.mat', screenid);
% 기존 캘리브레이션 파일을 템플릿으로 불러와 재보정
scal = DisplayUndistortionBVL('myBVLCalib_v2.mat', 'myBVLCalib.mat');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `caliboutfilename` | 보정 결과를 저장할 파일 경로 | `PsychToolboxConfigDir('GeometryCalibration')` 자동 생성 파일명 |
| `calibinfilename` | 2인자 호출 시 초기 템플릿으로 불러올 기존 캘리브레이션 파일 | 기본 직교 격자에서 시작 |
| `screenid` | 보정 대상 디스플레이 번호 (`calibinfilename` 지정 시 파일 내 값 사용) | 단일 모니터 자동 선택 / 다중 모니터 질의 |
| `xnum`, `ynum` | 수평·수직 캘리브레이션 점 개수 (홀수 권장; 짝수는 다음 홀수로 올림) | `37`, `27` |
| `referenceImage` | 격자 배경으로 띄울 `imread` 지원 이미지 파일 (이미지 자체 왜곡 보정용) | 없음 |
| `stereomode` | 캘리브레이션 표시에 사용할 스테레오 모드 | `0` (모노) |

반환값 `scal`은 모든 캘리브레이션 결과가 담긴 구조체입니다.

## 주의할 점

- PTB가 제공하는 기하학 왜곡 보정 도구 중 가장 검증되고 유연한 권장 방식입니다.
- 전역 모드(십자선 표시)에서는 평행이동·스케일·전단(shear)·사다리꼴·배럴/핀쿠션 왜곡을 일괄 조정하고, 로컬 모드(`좌클릭`/`l`)에서는 개별 점이나 영역을 선택해 방향키로 미세 조정합니다(`m`/가운데 버튼: 단계 크기, `r`/우클릭: 항목 전환·선택 해제, `Space`: 도움말, `ESC`: 저장 및 종료).
- 종료 시 실험 스크립트에 바로 붙여 넣을 수 있는 `PsychImaging` 로드 코드 스니펫을 콘솔에 출력합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionBVL](https://psychtoolbox.org/docs/DisplayUndistortionBVL) · 확인: 2026-12-26 · 관련: [CreateDisplayWarp](CreateDisplayWarp.md), [DisplayUndistortionBezier](DisplayUndistortionBezier.md), [AddImageUndistortionToGLOperator](AddImageUndistortionToGLOperator.md), [PsychImaging](../PsychImaging.md)</sub>
