# PanelFitterDemo — 패널 피터(화면 회전·해상도 맞춤) 사용 데모

> 📘 원문 번역본: [PanelFitterDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/PanelFitterDemo.md)

`PsychImaging()` 고수준 설정으로 `Screen('PanelFitter')`를 활용해 90도 단위 회전 프레임버퍼와 비원래 해상도 스케일링을 안전하게 구현하는 데모입니다. OS 디스플레이 설정으로 회전·해상도를 바꿀 때 생기는 자극 제시 타이밍 왜곡과 타임스탬프 오류를 피하면서 원하는 방향·크기로 자극을 그립니다.

## 자주 쓰는 예시

```matlab
PanelFitterDemo;  % 패널 피터 데모 실행

% 실험 스크립트에서 PsychImaging 태스크로 직접 설정할 때
PsychImaging('AddTask', 'General', 'UseDisplayRotation', 90);
PsychImaging('AddTask', 'General', 'UsePanelFitter', [1024 768], 'Centered');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 별도 인자 없이 실행하며, 내부 `PsychImaging` 태스크로 회전(`UseDisplayRotation`)과 해상도 맞춤(`UsePanelFitter`)을 시연 | — |

## 주의할 점

- 평판 패널과 프로젝터는 고정 픽셀 격자를 가지므로 OS 제어판에서 비원래 해상도나 화면 회전을 적용하면 지연, 비결정적 타이밍 변동, 디지털 리샘플링 흐림이 발생합니다. 디스플레이는 원래(최대) 해상도로 유지하고 패널 피터를 사용합니다.
- 현재 `PsychImaging` 고수준 설정에서는 **디스플레이 회전과 이미지 스케일링을 동시에 결합할 때 버그와 아티팩트**가 생길 수 있습니다(단독 사용은 정상 동작하며, 동시 사용 시 저수준 `Screen('PanelFitter')`를 직접 설정해야 합니다).
- 멀티샘플 안티앨리어싱은 구형 GPU 및 Apple macOS(OSX 10.9 Mavericks 등)에서 디스플레이 회전과 함께 동작하지 않으며(OpenGL 3.2+ GPU의 Linux/Windows에서는 동작), 패널 피터 처리로 최신 GPU 기준 `Screen('Flip')`당 1 ms 미만의 소폭 오버헤드가 발생합니다. 파일 위치는 `Psychtoolbox/PsychDemos/PanelFitterDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PanelFitterDemo](https://psychtoolbox.org/docs/PanelFitterDemo) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [PanelFitter](../Screen/PanelFitter.md), [Flip](../Screen/Flip.md)</sub>
