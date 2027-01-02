# VignettingCorrectionDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VignettingCorrectionDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VignettingCorrectionDemo — 디스플레이 비네팅·픽셀별 이득 보정 데모](../../docs/PsychDemos/VignettingCorrectionDemo.md)

---

##### > Psychtoolbox > PsychDemos

디스플레이 비네팅 제거(devignetting), 즉 픽셀별 이득 보정(per-pixel gain correction)을 수행하는 방법을 시연합니다.

사용법:

```matlab
VignettingCorrectionDemo([docolor=0][, precision=max]);
```

`'docolor'`를 0이 아닌 값으로 설정하면 기본값인 휘도 이득(luminance gain) 대신 색상 채널별 이득(per-color channel gains)을 계산하고 적용합니다.

`'precision'`은 정밀도와 속도 사이의 절충안을 선택합니다: `2` = 최대 정밀도·최소 속도, `1` = 균형, `0` = 최대 속도·최소 정밀도.

이득 보정은 메모리와 연산을 많이 사용하므로, 색상별 보정은 전역 휘도 전용 보정보다 느립니다. 이득 행렬(gainmatrix) 정의의 정밀도가 높을수록 느려지며, 디스플레이 해상도가 높을수록 느려집니다.

이 데모는 키를 두 번 누를 때까지 실행됩니다.

최신 그래픽 카드에서 Psychtoolbox는 제시되는 모든 자극에 휘도 또는 색상 이득 필드(gainfield)를 자동으로 적용할 수 있습니다. 각 픽셀 위치마다 개별적으로 이득 보정을 받을 수 있습니다. 이는 비디오 프로젝터(렌즈 비네팅 효과로 인한)나 평판 패널(시야각에 따른 대비 및 색상 의존성) 등 디스플레이 장치의 공간적 휘도 또는 색상 불균일성을 보정하는 데 유용합니다.

이 기능이 작동하고 적절한 속도를 내려면 최신 그래픽 하드웨어가 필요합니다.

이득 보정의 수학적 원리, 매개변수 및 기타 주목할 사항에 대한 설명은 `"help PsychImaging"`의 `'ColorCorrection'` 하위 섹션과 `"help PsychColorCorrection"`의 `'GainMatrix'` 하위 섹션을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VignettingCorrectionDemo.m`
