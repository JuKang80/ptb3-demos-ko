# GLSLDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GLSLDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GLSLDemo — GLSL OpenGL 셰이딩 언어 입문 데모](../../docs/PsychDemos/GLSLDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

```matlab
GLSLDemo
```

Psychtoolbox에서 GLSL(OpenGL Shading Language)을 사용하는 방법을 시연합니다.

OpenGL 셰이딩 언어(GLSL)를 사용하면 그래픽 하드웨어 자체에 업로드할 수 있는 특수 프로그램을 작성할 수 있습니다. 이러한 프로그램은 그래픽 하드웨어 내부에서 매우 효율적으로 실행됩니다. 이른바 버텍스 셰이더(Vertex-Shaders)는 정점(vertex) 단위로 실행되며, 변위(displacement), 색상(color), 법선 벡터(normal vectors)와 같은 정점별 속성을 계산하고 조작합니다. 이른바 프래그먼트 셰이더(Fragment-Shaders)는 백버퍼(backbuffer)에 그려지는 개별 프래그먼트(fragment) 또는 픽셀마다 실행됩니다. 이를 통해 예를 들어 사용자 정의 조명 모델(lighting model)을 구현하거나 이미지에 영상 처리를 수행할 수 있습니다.

GLSL 프로그램은 문법이 C 프로그래밍 언어와 매우 유사합니다. 기본적으로 C 언어에 행렬 및 벡터 수학 함수와 대표적인 그래픽스용 함수가 확장된 형태입니다.

이러한 기능은 컴퓨터 그래픽스 분야에서 비교적 최신 기술이므로 특정 그래픽 하드웨어는 버텍스 셰이더만 지원하거나, 프래그먼트 셰이더만 지원하거나, 아예 둘 다 지원하지 않을 수 있습니다. 따라서 이 데모가 전혀 실행되지 않거나 적어도 일부 셰이더가 실패하거나 예상치 못한 결과를 낼 수 있습니다. GLSL을 활용하려면 최신 그래픽 하드웨어가 장착된 컴퓨터가 필요합니다.

이 데모는 여러 셰이더 모음을 불러와 다양한 객체에 적용함으로써 몇 가지 시각적 효과를 시연합니다. 초기 베타 코드이므로 너무 많은 것을 기대하지는 마십시오. 주로 Psychtoolbox에서 셰이더 프로그래밍을 시작하는 방법을 보여 줍니다.

- `'n'` 키를 누르면 서로 다른 객체 사이를 전환합니다.
- `SPACE` 키를 누르면 서로 다른 셰이더 사이를 전환합니다.
- 다른 아무 키나 누르면 데모를 중지합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/GLSLDemo.m`
