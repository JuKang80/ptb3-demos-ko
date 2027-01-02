# ContrastModulatedNoiseTheClumsyStyleDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ContrastModulatedNoiseTheClumsyStyleDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ContrastModulatedNoiseTheClumsyStyleDemo — 구형 GPU용 대비 변조 노이즈 데모](../../docs/PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ContrastModulatedNoiseTheClumsyStyleDemo([noisesize=512] [, staticnoise=0])
```

이 데모는 오래된 구형 그래픽 하드웨어에서 대비 변조 노이즈(contrast modulated noise)를 렌더링하는 방법을 보여 줍니다. 크기가 `noisesize` x `noisesize` 픽셀인 무작위 노이즈 직사각형 이미지를 생성한 뒤 디스플레이에 그립니다.

실시간으로 노이즈의 대비(contrast)를 변조하기 위해 Alpha 블렌딩 기법을 사용합니다. 이 데모에서는 마우스 포인터를 움직여 지름 50픽셀의 "변조 원판(modulation disk)"을 끌고 다닐 수 있습니다. 원판 내부의 노이즈는 나머지 이미지의 대비인 `bgcontrast`와 다른 대비 `fgcontrast`를 가집니다(`fgcontrast` 및 `bgcontrast`는 코드 상단을 참조하십시오).

왼쪽 및 오른쪽 방향키를 눌러 원판 내부의 대비를 0.01 단위로 감소시키거나 증가시킬 수 있습니다. 위쪽 방향키를 누르면 원판 내부의 대비를 외부 대비와 같게 설정합니다. `ESCAPE` 키를 누르면 데모가 종료됩니다.

선택 플래그 `staticnoise`를 `1`로 설정하면 매 프레임 변하는 노이즈 대신 정적(static) 노이즈 이미지를 렌더링합니다. 매 프레임마다 노이즈 텍스처를 다시 생성할 필요가 없으므로 더 빠릅니다.

작동 원리는 다음과 같습니다. 기본적으로 표준 `Screen` 2D 그리기 명령을 사용하여 Alpha 채널에 "대비 값 가중치 맵(contrast values weight map)"을 그려, Alpha 채널이 `0.0`과 `1.0` 사이의 대비 값을 `1/256` 단계로 인코딩하도록 합니다. 그런 다음 고정된 대비의 노이즈 텍스처를 프레임버퍼에 그리면, Alpha 블렌딩 하드웨어가 Alpha 채널의 값을 이용해 그려진 노이즈 텍스처의 대비를 변조해 줍니다.

**하드웨어 요구 사항:** MacOS/X에서 ATI Radeon 8500 이상, NVidia Geforce2 이상. Intel MacBook의 Intel-GMA 950은 지원되지 않습니다!

**한계:** 이 데모는 구형 그래픽 하드웨어에서 실행되도록 설계되었으므로, 매우 우아하고 유연하며 빠른 구현을 가능하게 하는 Psychtoolbox 이미징 파이프라인(imaging pipeline)을 활용할 수 없습니다. 여기서는 하드웨어 제약을 최대한 우회하기 위해 다중 패스(multi-pass) 방식을 사용합니다. 이 방식에는 몇 가지 한계가 있습니다. 대비 변조 범위가 `0.0`~`1.0`으로 제한되고 정확도도 256단계로 제한됩니다. 노이즈 행렬을("일반" 8비트 256 회색조 범위에 맞춰야 하므로) 클램핑(clamping)하는 과정에서 원치 않게 노이즈 분포가 변형될 수 있습니다. 또한 여기서 사용한 다중 패스 방식은 매우 비효율적이어서 화면 갱신 속도가 꽤 낮습니다(예: ATI Radeon X1600이 탑재된 빠른 MacBookPro에서도 최대 약 15 fps).

최신 그래픽 하드웨어(ATI Radeon X1000 이상, NVidia Geforce 6000 이상)를 보유하고 있다면 대신 `ContrastModulatedNoiseTheElegantStyleDemo.m`을 살펴보십시오. 해당 데모는 이미징 파이프라인을 활용하여 자극 프로그래밍을 크게 단순화하고 여기 제시된 방식의 제약을 사실상 모두 해소합니다. 달성 가능한 화면 갱신 속도 역시 훨씬 더 높습니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.m`
