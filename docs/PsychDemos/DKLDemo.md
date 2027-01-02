# DKLDemo — DKL 색 공간 변환 및 등휘도 평면 데모

> 📘 원문 번역본: [DKLDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DKLDemo.md)

DKL(Derrington-Krauskopf-Lennie) 색 공간 루틴을 시연하며, MATLAB 그림 창에 DKL 등휘도 평면 이미지를 그리고 원추 대비 좌표를 DKL 좌표로 변환하는 예제를 보여 주는 스크립트입니다.

## 자주 쓰는 예시

```matlab
DKLDemo; % DKL 등휘도 평면 그림 생성 및 원추 대비→DKL 변환 검증 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 스크립트 상단의 `imageSize`(홀수)와 `whichCones`(기본 `StockmanSharpe`)를 직접 수정해 실행 | — |

## 주의할 점

- 그림 창에 표시되는 DKL 등휘도 평면 이미지는 실제 모니터 보정이 적용되지 않은 참고용 시각화입니다.
- `PTB3TestCal`과 `SetSensorColorSpace`를 사용하며 기본 원추 감도 데이터는 `StockmanSharpe`로 설정되어 있습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DKLDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DKLDemo](https://psychtoolbox.org/docs/DKLDemo) · 확인: 2026-12-26 · 관련: [CalDemo](CalDemo.md), [RenderDemo](RenderDemo.md)</sub>
