# DrawDots3DDemo — OpenGL 3D 점 그리기 및 GPU 속도 비교 데모

> 📘 원문 번역본: [DrawDots3DDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DrawDots3DDemo.md)

OpenGL 3D 모드에서 `moglDrawDots3D()`로 3D 점 필드를 렌더링하고, CPU 계산·GLSL 버텍스 셰이더·GPU VRAM 디스플레이 리스트의 속도 차이를 비교하는 데모입니다. 균일 분포 3D 점, 회전하는 Utah Teapot과 10,000개 입자 분수, 20초×3단계 속도 벤치마크, 워프 비행까지 4개 하위 데모로 구성됩니다.

## 자주 쓰는 예시

```matlab
DrawDots3DDemo;           % 일반 단안 3D 모드로 실행
DrawDots3DDemo(8);        % 적청 아나글리프 양안 스테레오(stereoMode=8)로 실행
DrawDots3DDemo(0, 4);     % 멀티샘플 안티앨리어싱을 켜고 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stereoMode` | 양안 스테레오 제시 모드 (`0`: 단안, `8`: 적청 아나글리프 등 `ImagingStereoDemo` 참고) | `0` |
| `multiSample` | 멀티샘플 안티앨리어싱 샘플 수 (`0`이면 비활성화) | `0` |

## 주의할 점

- GPU가 GLSL 버텍스 셰이더를 지원하지 않으면 10,000개 입자 분수 효과가 정상적으로 표시되지 않으며, 3단계 속도 벤치마크는 최대 프레임 속도 측정을 위해 VBL 동기화를 끄고 실행됩니다.
- `multiSample`을 `0`이 아닌 값으로 켜면 부드럽게 처리한 3D 점의 표시 품질이 오히려 저하될 수 있습니다.
- 실행 중 `ESC` 키로 다음 하위 데모로 넘어가고 마우스 클릭으로 일시정지·재개합니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/DrawDots3DDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawDots3DDemo](https://psychtoolbox.org/docs/DrawDots3DDemo) · 확인: 2026-12-26 · 관련: [ImagingStereoDemo](ImagingStereoDemo.md), [DotDemo](DotDemo.md), [DrawDots](../Screen/DrawDots.md)</sub>
