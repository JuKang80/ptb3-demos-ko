# CylinderAnnulusOpenGLDemo — 2D 텍스처 3D 원통 매핑 OpenGL 데모

> 📘 원문 번역본: [CylinderAnnulusOpenGLDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/CylinderAnnulusOpenGLDemo.md)

MATLAB에서 불러오거나 생성한 2D `Texture`를 `Screen('GetOpenGLTexture')`로 OpenGL에 넘겨 회전하는 3D 원통 표면에 입히는 데모입니다.

## 자주 쓰는 예시

```matlab
CylinderAnnulusOpenGLDemo;       % 지구 표면 JPEG 이미지를 3D 원통에 입혀 회전 표시
CylinderAnnulusOpenGLDemo(1, 4); % 체커보드 패턴에 픽셀당 4샘플 안티에일리어싱 적용
CylinderAnnulusOpenGLDemo(2);    % 단순 수직 고리(annulus) 패턴으로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `patternType` | 원통 표면에 입힐 텍스처 종류 (`0`: 지구 표면 JPEG, `1`: 체커보드 패턴, `2`: 단순 수직 고리 패턴) | `0` |
| `multiSample` | 픽셀당 멀티샘플 안티에일리어싱 샘플 수 (`0`이면 비활성화) | `0` |

## 주의할 점

- `multiSample` 안티에일리어싱은 해당 기능을 지원하는 그래픽 하드웨어에서만 적용되며, `patternType` `1`·`2`는 알고리즘 기반 `Texture` 생성과 고주파 경계 화질을 높이는 삼선형 밉맵 필터링을 함께 보여 줍니다.
- 기본 지구 표면 JPEG 이미지는 Linux/KDE `kdeworldclock`(GPL 라이선스) 출처이며, 아무 키나 누르면 데모가 종료됩니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/CylinderAnnulusOpenGLDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CylinderAnnulusOpenGLDemo](https://psychtoolbox.org/docs/CylinderAnnulusOpenGLDemo) · 확인: 2026-12-26 · 관련: [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md), [MakeTexture](../Screen/MakeTexture.md), [GetOpenGLTexture](../Screen/GetOpenGLTexture.md)</sub>
