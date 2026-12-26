# VignettingCorrectionDemo — 디스플레이 비네팅·픽셀별 이득 보정 데모

- 원문: https://psychtoolbox.org/docs/VignettingCorrectionDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `VignettingCorrectionDemo([docolor=0][, precision=max])`예요. 디스플레이 디비네팅(devignetting), 즉 픽셀별 이득(gain) 보정을 하는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요.

docolor를 0이 아닌 값으로 두면 기본 휘도 이득 대신 색 채널별 이득을 계산해 적용해요. precision은 정밀도와 속도의 맞바꿈을 골라요. 2는 최대 정밀도·최소 속도, 1은 균형, 0은 최대 속도·최소 정밀도예요.

이득 보정은 메모리와 계산을 많이 써서, 색별 보정은 전체 휘도만 보정하는 것보다 느려요. 이득 행렬(gainmatrix) 정의의 정밀도가 높을수록, 디스플레이 해상도가 높을수록 느려져요. 데모는 키를 두 번 누를 때까지 실행돼요.

현대 그래픽 카드에서는 Psychtoolbox가 제시되는 모든 자극에 휘도나 색 이득장(gainfield)을 자동으로 적용할 수 있어요. 픽셀 위치마다 따로 이득 보정을 받을 수 있어요. 이는 비디오 프로젝터의 렌즈 비네팅 효과나 평면 패널의 대비·색 시야각 의존성처럼, 디스플레이 장치의 공간적 휘도·색 불균일성을 보정하는 데 쓸모가 있어요. 동작하고 decent한 속도를 내려면 최근 그래픽 하드웨어가 필요해요.

이득 보정의 수학, 파라미터, 그 밖의 주목할 점은 PsychImaging 도움말의 'ColorCorrection' 소절과 PsychColorCorrection 도움말의 'GainMatrix' 소절을 보라고 안내해요.

파일 위치는 `Psychtoolbox/PsychDemos/VignettingCorrectionDemo.m`이에요.

[역주] 원문의 inhomogenities는 inhomogeneities의 오타로 보여요. compute intense 표기도 어색해요.
