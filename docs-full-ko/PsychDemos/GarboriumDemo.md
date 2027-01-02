# GarboriumDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GarboriumDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GarboriumDemo — 다수의 가보 패치 고속 중첩 그리기 데모](../../docs/PsychDemos/GarboriumDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
GarboriumDemo([ngabors=200] [, internalRotation=0])
```

귀여운 작은 가보(Gabor) 패치들로 가득한 수족관(aquarium)입니다!

이 데모는 `Screen('DrawTextures')` 명령을 사용하여 비슷한 이미지 다수(여기서는 위치, 크기, 방위가 서로 다른 가보 패치들)를 빠르게 그리는 방법을 보여 줍니다. 또한 Alpha 블렌딩(alpha blending)과 Psychtoolbox 이미징 파이프라인(imaging pipeline)을 사용하여 이미지 패치의 빠르고 수학적으로 정확한 선형 중첩(linear superposition)을 달성하는 방법도 보여 줍니다. MATLAB에서 큰 이미지를 미리 계산한 뒤 텍스처로 그려서도 올바른 중첩을 항상 얻을 수는 있지만, Alpha 블렌딩을 사용하면 연산을 그래픽 하드웨어로 넘길 수 있어 어떤 경우에는 100배 이상 속도를 높일 수 있습니다!

이 데모는 각자 무작위 방향으로 움직이는 수많은 귀여운 작은 가보 패치들로 이루어진 "수족관"을 보여 줍니다. 가끔 가보들이 서로 교차하는데, 이때 두 패치의 선형 중첩이 나타납니다.

애니메이션의 각 프레임에는 `ngabors`개의 패치가 포함되며, `ngabors`의 기본값은 `200`입니다. 그래픽 하드웨어와 CPU의 성능을 시험해 보고 싶다면 첫 번째 선택 매개변수 `ngabors`의 개수를 변경해 보십시오.

보통 가보 패치는 전체가 함께 회전하지만, 또 다른 회전 방식으로 이른바 내부 텍스처 회전(internal texture rotation, 코드 주석 참조)이 있으며, 두 번째 선택 인자 `internalRotation`을 `1`로 설정하여 선택할 수 있습니다.

키보드의 아무 키나 누르면 데모를 종료할 수 있습니다.

이 데모는 부동소수점 프레임버퍼(floating point framebuffer)를 지원하는 최신 그래픽 하드웨어(ATI Radeon X1000 이후, NVidia GeForce 6000 이후)가 필요합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GarboriumDemo.m`
