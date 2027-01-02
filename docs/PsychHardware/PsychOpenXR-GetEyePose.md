# PsychOpenXR('GetEyePose') — 한쪽 눈 렌더링 자세 조회 (하위 호환용)

지정한 렌더 패스(한쪽 눈)의 입체 뷰 렌더링에 필요한 모델뷰·카메라 행렬과 눈 인덱스를 반환합니다.

## 자주 쓰는 예시

```matlab
for renderPass = 0:1
    eyePose = PsychOpenXR('GetEyePose', hmd, renderPass, userTransformMatrix);
    Screen('SelectStereoDrawBuffer', window, eyePose.eyeIndex);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `renderPass` | 렌더 패스 번호 (`0`=첫 번째 패스, `1`=두 번째 패스) | 필수 |
| `userTransformMatrix` | 트래킹된 머리 자세에 전역 적용할 `4x4` 오른손 좌표계(RHS) 변환 행렬 | 단위 행렬(변환 없음) |
| `targetTime` | 프레임 표시 예상 시각(자세 예측 기준) | 드라이버 기본 예측 시각 |
| `eyePose` *(반환)* | `eyeIndex`(`0`=좌, `1`=우), `modelView`(OpenGL `GL_MODELVIEW`), `cameraView`(`modelView`의 역행렬) 구조체 | — |

## 주의할 점

- OpenXR 장치에서는 `PrepareRender` 대비 이점이 없고 오히려 오버헤드와 성능 저하를 유발할 수 있으므로, 구형 스크립트 하위 호환이 아니면 새 코드에서는 사용하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('PrepareRender')](PsychOpenXR-PrepareRender.md), [PsychOpenXR('GetInfo')](PsychOpenXR-GetInfo.md)</sub>
