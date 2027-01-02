# MorphDemo — moglmorpher 3D 모양 모핑·렌더링 데모

> 📘 원문 번역본: [MorphDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MorphDemo.md)

`moglmorpher`를 사용해 OBJ 파일에서 불러온 두 3D 모양을 사인 함수 시간 경과에 따라 서로에게로 연속 모핑·렌더링하는 데모입니다. 텍스처 적용, 메시 버텍스·와이어프레임·표면 법선 벡터 시각화, 예비 스테레오 렌더링 옵션을 함께 시험할 수 있습니다.

## 자주 쓰는 예시

```matlab
MorphDemo;              % 텍스처 없이 기본 3D 모양 모핑 데모 실행
MorphDemo(1, 0, 1, 0);  % 텍스처와 표면 법선 벡터를 함께 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `textureon` | `1`이면 물체에 텍스처 적용, `0`이면 텍스처 없이 음영만 표시 | `0` |
| `dotson` | `0` 표면만 표시, `1` 메시 버텍스 점 표시, `2` 메시 겹쳐 표시, `3`·`4` 투영된 2D 버텍스 좌표를 MATLAB 그림 창에도 표시 | `0` |
| `normalson` | `1`이면 표면 법선 벡터를 표면 위 작은 녹색 선으로 시각화 | 원문 미기재 |
| `stereomode` | `0`보다 큰 값이면 Psychtoolbox 내장 스테레오 알고리즘으로 두 시점 스테레오스코픽 렌더링 활성화 | 원문 미기재 |

## 주의할 점

- OpenGL-ES1 환경에서는 CPU 기반의 느린 모핑만 동작하며 `dotson` 플래그는 무시됩니다.
- `stereomode`는 매우 예비적인 단계로 아직 안정적으로 동작하지 않을 수 있습니다.
- 조작 키는 `a`(축소/멀리 이동), `z`(확대/가까이 이동), `k`·`l`(축 중심 회전), `Esc`(종료)입니다. 세부 기능은 `help moglmorpher`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MorphDemo](https://psychtoolbox.org/docs/MorphDemo) · 확인: 2026-12-26 · 관련: [MorphTextureDemo](MorphTextureDemo.md), [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md)</sub>
