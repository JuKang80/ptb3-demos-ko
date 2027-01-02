# ProceduralGarboriumDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ProceduralGarboriumDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ProceduralGarboriumDemo — 절차적 셰이더 Gabor 패치 수백 개 일괄 그리기](../../docs/PsychDemos/ProceduralGarboriumDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ProceduralGarboriumDemo([ngabors=200])
```

작고 귀여운 절차적 Gabor들로 가득한 수족관(aquarium) 데모입니다!

이 데모는 `Screen('DrawTextures')` 명령을 사용해 유사한 이미지 다수(여기서는 위치, 크기, 방향이 서로 다른 Gabor 패치들)를 빠르게 그리는 방법을 보여 줍니다. 또한 알파 블렌딩(alpha blending)과 Psychtoolbox 이미징 파이프라인을 사용해 빠르고 수학적으로 정확한 이미지 패치의 선형 중첩(linear superposition)을 구현하는 방법도 보여 줍니다. MATLAB에서 큰 이미지를 미리 계산한 뒤 텍스처로 그려서 올바른 중첩을 얻을 수도 있지만, 알파 블렌딩을 사용하면 연산을 그래픽 하드웨어로 넘길 수 있어 경우에 따라 100배 이상의 속도 향상을 얻을 수 있습니다!

더 나아가 이 데모는 MATLAB 안에서 원형(prototypical) Gabor 패치 이미지를 미리 계산하는 대신, 절차적 셰이딩(procedural shading)으로 Gabor 패치를 즉석에서(on-the-fly) 계산하는 방법을 시연합니다. `CreateProceduralGabor()` 명령으로 이러한 절차적 Gabor를 생성한 뒤 일반 `'DrawTexture'` 또는 `'DrawTextures'` 텍스처 그리기 명령으로 그릴 수 있습니다. 하지만 이 Gabor 패치는 일반 텍스처 같은 이미지가 아닙니다. 대신 매 그리기 연산마다 이른바 GLSL 셰이더 프로그램에 의해 계산되며, 빠른 그래픽 카드 내부에서 즉석으로 Gabor 공식이 평가됩니다.

이 방식은 표준 텍스처 기반 방식(`GarboriumDemo`에서 시연)에 비해 몇 가지 장점이 있습니다:
- GPU는 이런 종류의 작업에 극도로 빠르므로, 최신 GPU에서는 특히 큰 패치일수록 훨씬 더 빠르며 훨씬 높은 다시 그리기 속도를 달성할 수 있습니다.
- 출력 픽셀마다 공식이 즉석에서 평가되므로 Gabor 크기와 무관하게 리샘플링 아티팩트(resampling artifacts)가 전혀 발생하지 않습니다.
- 행렬을 다시 계산할 필요나 속도 저하 없이, 매 다시 그리기 주기마다 각 패치의 대비(contrast), 종횡비(aspect ratio), 공간 상수(spatial constant), 주파수(frequency), 위상(phase), 방향(orientation) 등 모든 주요 자극 매개변수를 즉석에서 변경할 수 있습니다.

이 방식의 단점은 최신 그래픽 하드웨어(GPU)가 필요하며, 자극 정의 공식을 쉽고 단순한 MATLAB 언어보다 사용하기 어렵고 프로그래밍 오류에 덜 관대한 GLSL 언어의 셰이더 프로그램으로 구현해야 한다는 점입니다. 즉, 미리 정의된 기본 자극(primitives) 세트만 사용하거나 다소 가파른 학습 곡선을 거쳐야 합니다. 현재 PTB는 이러한 자극을 여러 종류 제공합니다(자세한 내용은 `CreateProcedural*` 계열 함수 참고).

이 데모는 각자 무작위 방향으로 헤엄치는 작고 귀여운 Gabor 패치들로 가득한 "수족관"을 보여 줍니다. Gabor들이 서로 겹칠 때는 선형 중첩이 일어나는 모습을 볼 수 있습니다. 또한 더 생동감 있게 보이도록(그리고 물론 실행 중 주요 자극 매개변수를 동적으로 변경하는 모습을 보여 주기 위해) Gabor들이 위상을 이동하고 맥동(종횡비 변조, aspect ratio modulation)합니다.

애니메이션의 각 프레임에는 `'ngabors'`개의 패치가 포함되며 `ngabors`의 기본값은 `200`입니다. 그래픽 하드웨어와 CPU에 부하를 걸어 보고 싶다면 첫 번째 선택적 매개변수 `'ngabors'`의 개수를 변경해 보십시오.

키보드의 아무 키나 누르면 데모를 종료할 수 있습니다.

이 데모는 부동소수점 프레임버퍼(floating point framebuffer)를 지원하는 최신 그래픽 하드웨어(ATI Radeon X1000 이상, NVidia GeForce 6000 이상)가 필요합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ProceduralGarboriumDemo.m`
