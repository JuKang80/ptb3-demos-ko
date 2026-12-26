# FastMaskedNoiseDemo — 원형 구멍을 통해 노이즈 패치 빠르게 그리기

- 원문: https://psychtoolbox.org/docs/FastMaskedNoiseDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

FastMaskedNoiseDemo는 노이즈 패치를 그때그때 빠르게 생성하고 그리는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요. 패치는 알파 블렌딩을 이용해 원형 구멍(aperture)을 통해 보여요.

사용법은 `FastMaskedNoiseDemo([numRects=1][, rectSize=128][, scale=1])`예요. `numRects`는 프레임마다 생성하고 그릴 무작위 패치 수예요. `rectSize`는 생성되는 무작위 노이즈 이미지의 크기로, `rectSize`×`rectSize` 픽셀이고 Psychtoolbox 노이즈 텍스처의 크기와 같아요.

`scale`은 그리는 동안 텍스처에 적용하는 배율이에요. 예를 들어 `scale = 2`로 두면 노이즈 픽셀 하나하나가 복제돼 입력 노이즈 이미지보다 너비와 높이가 두 배인 이미지를 그려요. 이 데모에서는 최근접 이웃(nearest neighbour) 필터를 적용해 픽셀을 복제만 하고 이중선형 필터링은 하지 않아요. 무작위 픽셀 값들의 통계적 독립성을 지키는 데 중요하다고 원문이 강조해요.

> [역주] 원문은 `scale` 설명에서 "Scalefactor"를 한 단어로 붙여 써요.

원문은 인자를 바꿔 가며 FastNoiseDemo와 성능을 비교하면 다음을 알 수 있다고 해요. 자극을 더 크게 확대하는 비용은 최신 그래픽 하드웨어에서는 거의 공짜라, 해상도가 낮은 노이즈 자극을 만들어도 디스플레이 영역의 큰 부분을 채울 수 있어요. 구멍을 그리는 비용도 거의 공짜라 이 데모는 마스킹 없는 FastNoiseDemo와 거의 같은 속도로 돌아가요. 최신 그래픽 하드웨어가 텍스처 그리기와 알파 블렌딩에 고도로 최적화돼 있고, 구멍 텍스처는 빠른 온보드 VRAM에 캐시돼 그리기 속도가 빨라지기 때문이에요. 그리기 속도는 주로 Matlab이 새 무작위 점 숫자 행렬을 얼마나 빨리 계산하는지에 제한되고, 자극 이미지의 성질에는 제한되지 않아요.

> [역주] 원문은 그래픽 하드웨어를 "gfx-hardware"로 줄여 적어요.

파일 위치는 `Psychtoolbox/PsychDemos/FastMaskedNoiseDemo.m`이에요.
