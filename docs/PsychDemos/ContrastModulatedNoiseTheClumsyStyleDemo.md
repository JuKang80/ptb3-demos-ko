# ContrastModulatedNoiseTheClumsyStyleDemo — 구형 GPU용 대비 변조 노이즈 데모

> 📘 원문 번역본: [ContrastModulatedNoiseTheClumsyStyleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.md)

이미징 파이프라인을 지원하지 않는 구형 그래픽 하드웨어에서 다중 패스 `Alpha` 블렌딩으로 대비가 실시간 변조되는 노이즈 패치를 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
ContrastModulatedNoiseTheClumsyStyleDemo;         % 512x512 동적 노이즈 패치 실행
ContrastModulatedNoiseTheClumsyStyleDemo(256, 1); % 256x256 고정 노이즈로 빠른 프레임률 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `noisesize` | 무작위 노이즈 정사각형 패치의 한 변 크기(픽셀) | `512` |
| `staticnoise` | `1`이면 노이즈 `Texture`를 매 프레임 재생성하지 않고 고정 이미지 사용 (`0`: 동적 노이즈) | `0` |

## 주의할 점

- 구형 GPU용 다중 패스 방식이라 대비 범위가 `0.0~1.0`(8비트 256단계)으로 제한되고 8비트 클리핑으로 노이즈 분포가 왜곡될 수 있으며, 다시 그리기 속도도 낮습니다(Radeon X1600 기준 최대 약 15fps).
- macOS에서는 ATI Radeon 8500 또는 NVIDIA GeForce2 이상이 필요하며 Intel GMA 950에서는 동작하지 않습니다. 최신 GPU에서는 훨씬 단순하고 빠르며 정밀한 `ContrastModulatedNoiseTheElegantStyleDemo`를 사용합니다.
- 마우스로 지름 50픽셀 변조 원판을 움직이고 좌·우 화살표 키로 대비를 0.01 단위 조절, 위쪽 화살표 키로 배경 대비와 일치, `ESC` 키로 종료하며 파일 위치는 `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ContrastModulatedNoiseTheClumsyStyleDemo](https://psychtoolbox.org/docs/ContrastModulatedNoiseTheClumsyStyleDemo) · 확인: 2026-12-26 · 관련: [ContrastModulatedNoiseTheElegantStyleDemo](ContrastModulatedNoiseTheElegantStyleDemo.md), [BlendFunction](../Screen/BlendFunction.md), [PsychImaging](../PsychImaging.md)</sub>
