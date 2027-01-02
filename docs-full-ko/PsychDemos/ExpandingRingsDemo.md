# ExpandingRingsDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ExpandingRingsDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ExpandingRingsDemo — 절차적 텍스처로 확장 고리 자극 그리기 데모](../../docs/PsychDemos/ExpandingRingsDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ExpandingRingsDemo([ringtype=0])
```

GLSL 셰이더(GLSL shaders)와 Psychtoolbox 절차적 텍스처(procedural textures)를 사용하여 "확장하는 고리(expanding rings)" 자극을 생성합니다.

이 데모는 Psychtoolbox에서 "절차적 텍스처(procedural textures)"를 사용하는 방법을 설명합니다. 절차적 텍스처는 메모리의 이미지 행렬로 직접 표현되는 것이 아니라, 텍스처를 그리는 동안 작은 알고리즘인 셰이더(shader)를 통해 텍스처의 이미지 내용이 실시간으로 생성되는 텍스처입니다. 셰이더는 이미지 내용을 생성하기 위해 계산되는 수학 공식이나 모델을 구현하거나, 데이터 행렬의 내용을 읽어 그림으로 변환합니다. Psychtoolbox는 순수하게 알고리즘으로만 생성되는 무제한 크기의 순수 가상 텍스처(purely virtual textures)와, 알고리즘이 텍스처 내용을 그려질 무언가로 변환하는 하이브리드 텍스처(hybrid textures)를 모두 지원합니다.

이 알고리즘은 버텍스 셰이더(vertex shader), 지오메트리 셰이더(geometry shader), 프래그먼트 셰이더(fragment shader) 또는 이들의 조합으로 이루어진 GLSL 셰이더 프로그램으로 구현해야 합니다. 셰이더 프로그램은 파일에서 읽어 컴파일한 뒤 텍스처 생성 시점에 텍스처에 연결합니다. 절차적 텍스처는 최소한 하드웨어 프래그먼트 셰이더를 충분히 지원하는 그래픽 하드웨어에서만 동작합니다.

이 데모는 확장하고 이동할 수 있는 일련의 고리를 보여 주는 절차적 텍스처를 구현합니다. 셰이더는 순수 가상 텍스처에 연결됩니다. 텍스처는 표준 `Screen('DrawTexture')` 명령으로 그려지며, 그래픽 프로세서가 텍스처를 그리는 동안 각 출력 픽셀 위치에서 셰이더를 실행하여 자극의 이미지 내용을 실시간으로 생성합니다.

선택 매개변수 `'ringtype'`을 사용하면 서로 다른 고리 형태를 선택할 수 있습니다. 기본값은 `0`입니다.

- `0`: 빨간색 고리와 노란색 고리 사이의 경계가 뚜렷하게 전환됩니다(hard transitions).
- `1`: 경계 전환이 부드러운 사인파(smooth sine wave)로 모델링되어 노란색에서 빨간색으로, 그리고 다시 노란색으로 부드럽게 페이드됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ExpandingRingsDemo.m`
