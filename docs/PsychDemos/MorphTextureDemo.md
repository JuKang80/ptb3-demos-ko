# MorphTextureDemo — moglmorpher 3D 모양·텍스처 동시 모핑 데모

> 📘 원문 번역본: [MorphTextureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MorphTextureDemo.md)

`moglmorpher`를 사용해 OBJ 파일의 두 3D 모양과 두 텍스처를 사인 함수 시간 경과에 따라 동시에 연속 모핑·렌더링하는 데모입니다. 빠른 오프스크린 창 옵션으로 최신 그래픽 하드웨어에서 모핑 성능을 높이는 방법도 함께 보여 줍니다.

## 자주 쓰는 예시

```matlab
MorphTextureDemo;             % 호환성 우선 기본 모드로 3D 모양·텍스처 모핑 실행
MorphTextureDemo(0, 0, 0, 1); % 최신 GPU에서 빠른 오프스크린 창 지원 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dotson` | `0` 표면만 표시, `1` 메시 버텍스 점 표시, `2` 메시 겹쳐 표시, `3`·`4` 투영된 2D 버텍스 좌표를 MATLAB 그림 창에도 표시 | `0` |
| `normalson` | `1`이면 표면 법선 벡터를 표면 위 작은 녹색 선으로 시각화 | 원문 미기재 |
| `stereomode` | `0`보다 큰 값이면 Psychtoolbox 내장 스테레오 알고리즘으로 두 시점 스테레오스코픽 렌더링 활성화 | 원문 미기재 |
| `usefastoffscreenwindows` | `0`이면 모든 그래픽 카드 호환 모드, `1`이면 최신 하드웨어에서 빠른 오프스크린 창으로 모핑 가속 | `0` |

## 주의할 점

- `usefastoffscreenwindows=1`은 최신 그래픽 하드웨어에서만 지원되므로, 구형 카드나 호환성 문제가 있을 때는 기본값 `0`을 사용합니다.
- `stereomode`는 매우 예비적인 단계로 아직 안정적으로 동작하지 않을 수 있습니다.
- 조작 키는 `a`(축소/멀리 이동), `z`(확대/가까이 이동), `k`·`l`(축 중심 회전), `Esc`(종료)입니다. 세부 기능은 `help moglmorpher`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphTextureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MorphTextureDemo](https://psychtoolbox.org/docs/MorphTextureDemo) · 확인: 2026-12-26 · 관련: [MorphDemo](MorphDemo.md), [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md)</sub>
