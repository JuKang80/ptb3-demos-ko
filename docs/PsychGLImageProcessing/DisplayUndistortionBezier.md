# DisplayUndistortionBezier — 베지에 곡면 기반 대화형 기하학 왜곡 보정

> 📘 원문 번역본: [DisplayUndistortionBezier — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionBezier.md)

마우스와 키보드로 베지에(Bezier/NURBS) 곡면 제어점을 옮겨가며 프로젝터·CRT 디스플레이의 기하학 왜곡 보정 파일을 만드는 대화형 캘리브레이션 도구입니다.

## 자주 쓰는 예시

```matlab
% 기본 2x2 제어점(사다리꼴·회전·이동 보정용)으로 캘리브레이션 실행
DisplayUndistortionBezier('myBezierCalib.mat');
% 3x3 제어점과 이전 캘리브레이션 파일을 불러와 이어서 보정
DisplayUndistortionBezier('myBezierCalib.mat', 3, 3, 100, [], [], 0, [], 'prevCalib.mat');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `caliboutfilename` | 보정 결과를 저장할 `.mat` 파일 경로 | 현재 폴더 `'BezierCalibdata.mat'` |
| `xnum`, `ynum` | 수평·수직 제어점 개수 (많을수록 유연하지만 작업이 번거로움; 실행 시간에는 영향 없음) | `2`, `2` |
| `subdivision` | 베지에 곡면 메쉬 분할 해상도 (높을수록 정밀하지만 실행 시 GPU 부담 증가) | `100` |
| `imagename` | 격자 대신 띄워 확인할 테스트 이미지 파일 경로 | 기본 내장 이미지 |
| `screenid` | 보정할 대상 디스플레이 번호 | `max(Screen('Screens'))` |
| `stereomode` | 스테레오 모드 (예: `[6 1]`은 애너글리프 스테레오 우안) | `0` (모노) |
| `winrect` | 캘리브레이션 창 영역 사각형 | `[]` (전체 화면) |
| `calibinfilename` | 이어서 수정할 기존 캘리브레이션 파일 경로 | 없음 (초기 격자 시작) |
| `refimagename` | 참조 이미지 파일 경로 | 생략 가능 |

## 주의할 점

- 사용법은 단순하지만 기능이 제한적이므로, 대부분의 실제 디스플레이 보정에는 더 강력하고 검증된 [DisplayUndistortionBVL](DisplayUndistortionBVL.md)이 권장됩니다.
- 마우스로 녹색 제어점을 드래그하거나 방향키(Shift로 빠른 이동)로 위치를 조정하고, `Space` 키로 격자/테스트 이미지를 전환하며 `ESC` 키로 저장 후 종료합니다.
- 저장된 파일은 `PsychImaging('AddTask', ..., 'GeometryCorrection', caliboutfilename)`으로 실험 스크립트에 로드합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionBezier](https://psychtoolbox.org/docs/DisplayUndistortionBezier) · 확인: 2026-12-26 · 관련: [DisplayUndistortionBVL](DisplayUndistortionBVL.md), [CreateDisplayWarp](CreateDisplayWarp.md), [PsychImaging](../PsychImaging.md)</sub>
