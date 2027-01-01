# CreateDisplayWarp — 캘리브레이션 파일로 기하학 왜곡 보정 워프 구조체 생성

> 📘 원문 번역본: [CreateDisplayWarp — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateDisplayWarp.md)

디스플레이 기하학 캘리브레이션 파일(`calibfilename`)을 읽어 지정한 온스크린 창에 적용할 기하학 워프(warp) 구조체를 생성하는 내부 도우미 함수입니다.

## 자주 쓰는 예시

```matlab
% 일반 실험 스크립트에서는 직접 호출 대신 PsychImaging을 통해 자동 호출합니다
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'LeftView', 'GeometryCorrection', 'mycalib.mat');
win = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 기하학 보정을 적용할 온스크린 창 핸들 | 생략 불가 |
| `calibfilename` | 캘리브레이션 결과 파일 경로 (`DisplayUndistortionBVL`, `DisplayUndistortionBezier`, `DisplayUndistortionCSV` 등 생성 파일) | 생략 불가 |
| `showCalibOutput` | `0`이 아니면 캘리브레이션 디버그 정보 출력 | `0` |

반환값 `[warpstruct, filterMode]`는 `PsychImaging('AddTask', viewchannel, 'GeometryCorrection', warpstruct)`에 넘길 워프 구조체와 필터 모드입니다.

## 주의할 점

- 일반 PTB 스크립트에서는 직접 호출하지 않고 `PsychImaging('AddTask', viewchannel, 'GeometryCorrection', calibfilename)`을 사용하는 것이 표준입니다.
- `DisplayUndistortionBVL` 파일을 `PsychImaging`에 넘길 때는 `debug`, `xsampling`(기본 `73`), `ysampling`(기본 `53`), `replicate`(기본 `[1, 1]`) 옵션을 추가로 지정할 수 있습니다.
- 지원되는 캘리브레이션 생성 루틴 중 실무에는 3차 다항식 표면 기반 [DisplayUndistortionBVL](DisplayUndistortionBVL.md)이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateDisplayWarp](https://psychtoolbox.org/docs/CreateDisplayWarp) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [DisplayUndistortionBVL](DisplayUndistortionBVL.md), [DisplayUndistortionBezier](DisplayUndistortionBezier.md), [AddImageUndistortionToGLOperator](AddImageUndistortionToGLOperator.md)</sub>
