# DisplayUndistortionCSV — NVidia Warp API 호환 CSV 워프 메쉬 가져오기

> 📘 원문 번역본: [DisplayUndistortionCSV — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/DisplayUndistortionCSV.md)

세미콜론(`;`) 구분 ASCII CSV 파일에 정의된 사각형 워프 메쉬(NVidia Warp API 호환 형식)를 불러와 PTB 기하학 왜곡 보정 파일로 변환합니다.

## 자주 쓰는 예시

```matlab
% CSV 메쉬 파일을 PTB 캘리브레이션 파일로 변환
scal = DisplayUndistortionCSV('warp_mesh.csv', 'warp_calib.mat', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `calibinfilename` | 헤더 1줄 + 최소 4줄의 `vx;vy;tx;ty;c;r` 데이터로 구성된 세미콜론 구분 ASCII 파일 경로 | 생략 불가 |
| `caliboutfilename` | 변환된 PTB 캘리브레이션 파일을 저장할 경로 | `PsychToolboxConfigDir('GeometryCalibration')` 자동 생성 파일명 |
| `screenid` | 기본 출력 파일명 생성에 사용할 대상 디스플레이 번호 | `0` |

반환값 `scal`은 가져온 워프 메쉬 캘리브레이션 구조체입니다.

## 주의할 점

- 입력 CSV의 각 행은 출력 정점 `(vx, vy)`, 대응 입력 프레임버퍼 좌표 `(tx, ty)`, 열·행 인덱스 `(c, r)` 6개 열로 이루어지며, 원점 `(0, 0)`은 좌상단, 정규화 범위 `0.0–1.0`이 화면 너비·높이에 대응합니다(범위 밖 값은 화면 모서리로 클리핑).
- 사각형(`GL_QUADS`) 내부 픽셀은 이중선형 보간되며, 곡면 스크린 프로젝션이나 NVidia Quadro Warp API용으로 만든 메쉬 파일을 PTB에서 재사용할 때 유용합니다.
- 실행이 끝나면 `PsychImaging`으로 보정 파일을 로드하는 코드 스니펫을 콘솔에 출력합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisplayUndistortionCSV](https://psychtoolbox.org/docs/DisplayUndistortionCSV) · 확인: 2026-12-26 · 관련: [CreateDisplayWarp](CreateDisplayWarp.md), [DisplayUndistortionLabRiggerMouseStim](DisplayUndistortionLabRiggerMouseStim.md), [PsychImaging](../PsychImaging.md)</sub>
