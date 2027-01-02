# DrawDots3DDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DrawDots3DDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DrawDots3DDemo — OpenGL 3D 점 그리기 및 GPU 속도 비교 데모](../../docs/PsychDemos/DrawDots3DDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

`DrawDots3DDemo` — 3D 점을 빠르게 그리는 방법을 보여 줍니다.

### 사용법 (Usage)

```matlab
DrawDots3DDemo([stereoMode=0][, multiSample=0]);
```

이 데모는 OpenGL 3D 모드에서 3D 점을 그리기 위해 `moglDrawDots3D()` 함수를 사용하는 방법을 보여 줍니다. 이 함수는 일반 2D 모드에서 2D 점을 그리는 `Screen('DrawDots')`와 대부분 동등합니다.

첫 번째 하위 데모는 Diederick Niehorster가 기여한 특수 샘플링 절차 `CreateUniformDotsIn3DFrustum()`을 사용하여 3D 장면 전체를 균일하게 샘플링된 무작위 3D 점들로 채웁니다.

두 번째 하위 데모는 최신 GPU에서 GLSL 버텍스 셰이더(vertex shader)를 사용하여 복잡한 3D 점 필드의 렌더링 속도를 높이는 방법을 보여 줍니다. 멋지게 음영 처리되어 천천히 회전하는 "유타 주전자(Utah Teapot)"가 표시됩니다. 주전자 아래에는 OpenGL 조명이 적용되고 CPU의 MATLAB/Octave에서 위치가 계산되는 100개의 3D 점으로 이루어진 단순한 "반짝이는 불꽃(sparkling fire)"이 있습니다. 주전자는 주둥이(nozzle)에서 다채로운 입자 분수도 뿜어냅니다. 이 분수는 10,000개의 입자로 구성되며, 입자 궤적은 GLSL 버텍스 셰이더를 통해 GPU에서 계산됩니다. 사용 중인 GPU가 셰이더를 지원하지 않으면 마법 같은 분수가 표시되지 않아 이 하위 데모가 다소 심심하게 보일 수 있다는 점에 유의하십시오.

세 번째 하위 데모는 속도 대결(speed shootout)입니다. 수직 귀선 동기화(sync of display updates to the vertical retrace)를 끈 상태에서 두 번째 데모와 같은 분수를 가능한 한 빠르게 그립니다. 분수는 각각 20초씩 총 3회 그려집니다. 첫 번째는 순수 MATLAB으로 궤적을 계산하고, 두 번째는 데모 2와 동일한 셰이더를 사용하며, 세 번째는 셰이더를 사용하되 추가적인 속도 향상을 위해 모든 데이터를 GPU의 빠른 VRAM에 저장하는 OpenGL 디스플레이 리스트(display lists)를 함께 적용합니다. 이 세 가지 벤치마크 실행이 끝나면 데모가 종료되며 세 가지 방법으로 달성한 평균 화면 갱신 속도를 출력합니다. 최신 그래픽 카드가 탑재된 최신 시스템에서는 `GPU+VRAM` 대 `GPU` 대 `MATLAB/CPU` 간의 매우 극적인 속도 차이를 확인할 수 있을 것입니다.

네 번째 하위 데모는 관찰자 쪽으로 다가오면서 팽창하는 입자 분수를 생성하여 "워프 비행(warp-flight)"을 시뮬레이션합니다.

덧붙여, 훌륭한 3D 스테레오 장비나 최소한 애너글리프(anaglyph) 안경을 가지고 있다면 스테레오 디스플레이 옵션도 꼭 사용해 보십시오(예: 적-청 애너글리프의 경우 `stereoMode == 8`).

`ESCape` 키를 누르면 데모가 계속 진행되어 다음 하위 데모로 넘어갑니다. 마우스를 클릭하면 일부 데모가 일시 정지되며, 다시 클릭하면 계속 진행됩니다.

### 선택 매개변수 (Optional parameter)

- `stereoMode`: 0이 아닌 값으로 설정하면 최소한 두 번째 데모를 `stereoMode` 플래그로 지정된 방식의 양안 스테레오 제시 모드(binocular stereo presentation mode)로 렌더링합니다. 사용 가능한 모드는 예를 들어 `ImagingStereoDemo`를 참조하십시오.
- `multiSample`: 0이 아닌 값으로 설정하면 멀티샘플 안티앨리어싱(multi-sample anti-aliasing)을 활성화합니다. 다만 부드럽게 처리된(smoothed) 3D 점에서는 대개 좋은 결과를 주지 않습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/DrawDots3DDemo.m`
