# PsychColorCorrection — 이미징 파이프라인 GPU 색·감마 보정 제어

> 📘 원문 번역본: [PsychColorCorrection — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/PsychColorCorrection.md)

PTB 이미징 파이프라인에 내장된 GPU 색·감마 보정 메서드(`SimpleGamma`, `LookupTable`, `LookupTable3D`, `GainMatrix`, `MatrixMultiply4`, `SensorToPrimary`, `xyYToXYZ`, `AnaglyphStereo` 등)를 설정하고 실행 중 매개변수를 변경합니다.

## 자주 쓰는 예시

```matlab
% 1) 창 열기 전 PsychImaging으로 색 보정 방식 등록
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'FinalFormatting', 'DisplayColorCorrection', 'SimpleGamma');
win = PsychImaging('OpenWindow', screenid, 0.5);
% 2) 창을 연 뒤 실행 중 감마 설정 (다음 Screen('Flip')부터 반영)
PsychColorCorrection('SetEncodingGamma', win, 1/2.2);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 실행할 하위 명령 (`'SetEncodingGamma'`, `'SetExtendedGammaParameters'`, `'SetColorClampingRange'`, `'SetMultMatrix4'`, `'SetSensorToPrimary'`, `'SetLookupTable'`, `'SetLookupTable3D'`, `'SetGainMatrix'`, `'Verbosity'`) | 생략 불가 |
| `window` | 색 보정이 활성화된 온스크린 창 핸들 (`'Verbosity'` 제외) | 생략 불가 |
| `varargin` | 하위 명령별 설정값 (`gamma`, `min`/`max`, `minL`/`maxL`/`gain`/`bias`, 4×4 `matrix`, `cal` 구조체, 1D/3D `clut`, 2D/3D `gain` 행렬 등) | 하위 명령별 기본값 |
| `viewId` | 스테레오 환경에서 변경할 뷰 채널 (`'AllViews'`, `'LeftView'`, `'RightView'`) | 전체 적용 |

## 주의할 점

- 일반 8비트 프레임버퍼의 단순 감마 보정은 그래픽카드 하드웨어 LUT(`Screen('LoadNormalizedGammaTable')`)가 더 효율적이며, 이 함수는 주로 Bits++ `Mono++`/`Color++`, VideoSwitcher, 3D LUT·픽셀별 게인 행렬(`GainMatrix`) 등 고정밀·복합 보정이 필요할 때 사용합니다.
- 여러 보정 작업을 조합할 때는 등록 순서가 중요합니다. 예를 들어 `'GainMatrix'`는 비선형 감마 보정보다 먼저 등록해야 올바른 결과를 얻습니다.
- 모든 런타임 `Set*` 하위 명령은 `PsychImaging('OpenWindow', ...)` 이후에 호출해야 하며, 변경 내용은 다음 `Screen('Flip')`부터 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychColorCorrection](https://psychtoolbox.org/docs/PsychColorCorrection) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [BitsPlusPlus](BitsPlusPlus.md), [VignetCalibration](VignetCalibration.md), [SetAnaglyphStereoParameters](SetAnaglyphStereoParameters.md)</sub>
