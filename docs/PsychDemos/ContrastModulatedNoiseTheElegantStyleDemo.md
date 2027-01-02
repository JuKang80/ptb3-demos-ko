# ContrastModulatedNoiseTheElegantStyleDemo — 이미징 파이프라인 대비 변조 노이즈 데모

> 📘 원문 번역본: [ContrastModulatedNoiseTheElegantStyleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.md)

Psychtoolbox 이미징 파이프라인과 고정밀 부동소수점 프레임버퍼(16bpc float)를 이용해 최신 그래픽 하드웨어에서 대비 변조 노이즈를 빠르고 정밀하게 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
ContrastModulatedNoiseTheElegantStyleDemo;         % 512x512 동적 노이즈 패치 실행
ContrastModulatedNoiseTheElegantStyleDemo(512, 1); % 고정 노이즈 Texture로 최고 속도 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `noisesize` | 무작위 노이즈 정사각형 패치의 한 변 크기(픽셀) | `512` |
| `staticnoise` | `1`이면 노이즈 `Texture`를 매 프레임 재생성하지 않고 고정 이미지 사용 (`0`: 동적 노이즈) | `0` |

## 주의할 점

- ATI Radeon X1000 또는 NVIDIA GeForce 6000 이상 GPU가 필요하며, 기본 16bpc float(약 1024단계) 정밀도로 동작하고 Radeon HD2000 / GeForce 8000 이상에서는 코드 한 줄 변경으로 32bpc float(약 800만 단계)까지 높일 수 있습니다.
- 표준 2D 그리기 명령으로 설정하는 대비 값 범위는 macOS에서 `0.0~1.0`으로 제한되지만, Windows와 Linux에서는 제한이 없습니다.
- 마우스로 지름 50픽셀 변조 원판을 옮기고 좌·우 화살표 키로 대비를 0.01 단위 조절, 위쪽 화살표 키로 배경과 통일, `ESC` 키로 종료하며 파일 위치는 `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ContrastModulatedNoiseTheElegantStyleDemo](https://psychtoolbox.org/docs/ContrastModulatedNoiseTheElegantStyleDemo) · 확인: 2026-12-26 · 관련: [ContrastModulatedNoiseTheClumsyStyleDemo](ContrastModulatedNoiseTheClumsyStyleDemo.md), [PsychImaging](../PsychImaging.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
