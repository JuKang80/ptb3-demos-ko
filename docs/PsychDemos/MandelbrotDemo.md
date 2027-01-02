# MandelbrotDemo — GPU 셰이더로 만델브로 집합을 그리는 절차적 텍스처 데모

> 📘 원문 번역본: [MandelbrotDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MandelbrotDemo.md)

GLSL 프래그먼트 셰이더를 순수 가상 텍스처(procedural texture)에 연결해 프랙털 만델브로 집합(Mandelbrot set)을 GPU에서 실시간으로 계산·시각화하는 데모입니다. 표준 `Screen('DrawTexture')`의 `sourceRect` 인자로 특정 영역을 확대·탐색하는 절차적 텍스처 활용법을 보여 줍니다.

## 자주 쓰는 예시

```matlab
help MandelbrotDemo;  % 로컬 소스 헤더에서 세부 동작 확인
MandelbrotDemo;       % GPU 절차적 텍스처 만델브로 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(원문 미기재)` | 공식 문서에 호출 구문과 인자 설명이 없어 인자 없이 실행하거나 로컬 소스 확인 필요 | — |

## 주의할 점

- 하드웨어 프래그먼트 셰이더를 충분히 지원하는 그래픽 하드웨어에서만 동작하며, 그려지는 픽셀마다 방정식을 최대 150회 반복하므로 오래된 GPU에서는 느릴 수 있습니다.
- 마우스를 부드럽게 움직여 집합 내부를 스크롤하고 왼쪽·오른쪽 버튼으로 확대·축소하며, 키보드 아무 키나 누르면 종료합니다.
- 사용된 셰이더는 OpenGL "Orange Book"에 수록된 3DLabs 저작권 코드이며, 라이선스는 `PsychDemos/OpenGLDemos/GLSLDemoShaders/3DLabs-License.txt`에서 확인합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MandelbrotDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MandelbrotDemo](https://psychtoolbox.org/docs/MandelbrotDemo) · 확인: 2026-12-26 · 관련: [DrawTexture](../Screen/DrawTexture.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [ProceduralNoiseDemo](ProceduralNoiseDemo.md)</sub>
