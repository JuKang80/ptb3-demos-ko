# SetCompressedStereoSideBySideParameters — HDMI 압축 Side-by-Side 스테레오 배치 조정

> 📘 원문 번역본: [SetCompressedStereoSideBySideParameters — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/SetCompressedStereoSideBySideParameters.md)

좌우안 프레임을 가로로 절반 압축해 한 프레임버퍼에 나란히 배치하는 HDMI 압축 Side-by-Side 스테레오의 오프셋과 배율 매개변수를 변경합니다.

## 자주 쓰는 예시

```matlab
% 창 설정 시 압축 Side-by-Side 스테레오 활성화 (내부에서 기본 파라미터 자동 적용)
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo');
win = PsychImaging('OpenWindow', screenid, 0, [], [], [], 2);
% 기본값이 아닌 배치·배율이 필요할 때 창을 연 뒤 직접 조정
SetCompressedStereoSideBySideParameters(win, [0, 0], [0.5, 1], [0.5, 0], [0.5, 1]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 스테레오 모드 `2`/`3` 또는 `'SideBySideCompressedStereo'`로 연 온스크린 창 핸들 | 생략 불가 |
| `leftOffset` | 좌안 프레임버퍼의 좌상단 `[x, y]` 상대 오프셋 (창 너비·높이 단위, 예: `[0, 0]`) | 내장 기본값 |
| `leftScale` | 좌안 이미지 `[sx, sy]` 배율 (예: `[0.5, 1]`은 가로 절반 압축) | 내장 기본값 |
| `rightOffset` | 우안 프레임버퍼의 좌상단 `[x, y]` 상대 오프셋 (예: `[0.5, 0]`) | 내장 기본값 |
| `rightScale` | 우안 이미지 `[sx, sy]` 배율 (예: `[0.5, 1]`) | 내장 기본값 |

## 주의할 점

- 사용자 코드는 좌우안 버퍼에 전체 해상도로 자극을 그리고, `Screen('Flip')`이 가로로 압축해 출력하면 3D HDMI 디스플레이가 각 절반을 전체 폭으로 다시 늘려 표시합니다.
- `PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo')`로 설정하거나 스테레오 모드 `2`·`3`을 사용해야 동작하며, 기본 배치를 그대로 쓸 때는 `PsychImaging`이 자동으로 호출하므로 별도 호출이 필요 없습니다.
- 비압축 나란히 스테레오 모드(`4`, `5`)에는 [SetStereoSideBySideParameters](SetStereoSideBySideParameters.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SetCompressedStereoSideBySideParameters](https://psychtoolbox.org/docs/SetCompressedStereoSideBySideParameters) · 확인: 2026-12-26 · 관련: [SetStereoSideBySideParameters](SetStereoSideBySideParameters.md), [ImagingStereoDemo](../PsychDemos/ImagingStereoDemo.md), [PsychImaging](../PsychImaging.md)</sub>
