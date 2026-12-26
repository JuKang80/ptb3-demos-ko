# FastNoiseDemo — 노이즈 패치를 빠르게 생성·그리며 벤치마크하기

- 원문: https://psychtoolbox.org/docs/FastNoiseDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

FastNoiseDemo는 노이즈 패치를 그때그때 빠르게 생성하고 그리는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요. 부하를 바꿔 가며 시스템 벤치마크에 쓸 수 있어요. 알파 블렌딩으로 마스킹된 자극을 효율적으로 그리는 방법은 FastMaskedNoiseDemo를 같이 보라고 안내해요.

사용법은 `FastNoiseDemo([numRects=1][, rectSize=128][, scale=1][, syncToVBL=1][, dontclear=0])`예요. `numRects`는 프레임마다 생성하고 그릴 무작위 패치 수예요. `rectSize`는 생성되는 무작위 노이즈 이미지의 크기로, `rectSize`×`rectSize` 픽셀이고 Psychtoolbox 노이즈 텍스처의 크기와 같아요.

`scale`은 그리는 동안 텍스처에 적용하는 배율이에요. 예를 들어 `scale = 2`로 두면 노이즈 픽셀 하나하나가 복제돼 입력 노이즈 이미지보다 너비와 높이가 두 배인 이미지를 그려요. 이 데모에서는 최근접 이웃(nearest neighbour) 필터를 적용해 픽셀을 복제만 하고 이중선형 필터링은 하지 않아요. 무작위 픽셀 값들의 통계적 독립성을 지키는 데 중요하다고 원문이 강조해요.

`syncToVBL`이 1이면 버퍼 스왑을 수직 귀선(vertical retrace)에 동기화하고, 0이면 그리기가 끝나는 즉시 바꿔요. 0은 시스템 전체 벤치마크에 유용해요. 측정된 프레임률이 모니터 주사율(refresh rate)에 제한되지 않아 루프에 여유가 얼마나 남았는지 가늠할 수 있기 때문이에요. `dontclear`를 1로 두면 Flip 뒤 백버퍼를 배경색으로 자동 지우지 않아요. 오래된 그래픽 하드웨어에서는 최대 1밀리초를 아낄 수 있어요.

> [역주] 원문은 `scale` 설명에서 "Scalefactor"를 한 단어로 붙여 쓰고, `syncToVBL` 설명에서 "bufferswaps"도 붙여 써요. 또 벤치마크 환경 표기에서 "3.2 Ghz", "NVidia", "M$-Windows XP SP3"처럼 적어요.

원문이 든 예시 결과는 Intel Pentium-4 3.2 Ghz 기기에 NVidia GeForce 7800 GTX 그래픽 카드를 달고 M$-Windows XP SP3에서 실행한 값이에요. 256×256 노이즈 픽셀 패치 두 개를 1~5 사이 배율로 확대하면 다시 그리기 속도는 100 Hz예요. 패치 하나면 196 Hz예요. 128×128 패치 두 개면 360~380 Hz, 하나면 670 Hz예요.

파일 위치는 `Psychtoolbox/PsychDemos/FastNoiseDemo.m`이에요.
