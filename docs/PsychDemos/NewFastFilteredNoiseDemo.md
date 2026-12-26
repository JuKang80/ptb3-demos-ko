# NewFastFilteredNoiseDemo — GLSL 셰이더로 노이즈 패치 만들고 거르기

- 원문: https://psychtoolbox.org/docs/NewFastFilteredNoiseDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

NewFastFilteredNoiseDemo는 GLSL 프래그먼트 셰이더를 써서 노이즈 패치를 그때그때 빠르게 만들고 거르고 그리는 방법을 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `NewFastFilteredNoiseDemo([filtertype=1][, rectSize=128][, kwidth=5][, scale=1][, syncToVBL=1][, dontclear=0][, validate=0])`예요. `validate`의 의미는 원문에 적혀 있지 않아 미확인이에요.

부하를 바꿔 가며 시스템을 벤치마크하는 데 쓰라고 원문이 안내해요. 이 데모가 마음에 들면 알파 블렌딩으로 마스킹된 자극을 효율적으로 그리는 방법을 보여 주는 FastMaskedNoiseDemo도 보라고 해요.

`filtertype`은 적용할 필터의 종류로, 지원하는 필터는 아래 switch 문을 보라고 원문이 적어요. 0은 필터링 없음을, 1은 가우시안 블러를 골라요. `rectSize`는 생성되는 무작위 노이즈 이미지의 크기로 rectSize 곱하기 rectSize 픽셀이며, Psychtoolbox 노이즈 텍스처의 크기이기도 해요. `kwidth`는 커널 크기를 바꿀 수 있는 필터에서 커널 크기로, kwidth 곱하기 kwidth 컨볼루션 커널을 만들어요. `scale`은 그리는 동안 텍스처에 적용할 배율이에요. 예를 들어 scale을 2로 설정하면 노이즈 픽셀마다 복제되어 입력 노이즈 이미지의 너비와 높이가 두 배인 이미지를 그려요. 이 데모에서는 최근접 이웃 필터를 적용해서 픽셀을 그냥 복제하고 이중선형 필터링을 하지 않는데, 무작위 픽셀 값의 통계적 독립성을 지키는 데 중요하다고 원문이 강조해요.

`syncToVBL`이 1이면 버퍼 스왑을 수직 귀선(vertical retrace)에 동기화하고, 0이면 그리기가 끝나자마자 즉시 스왑해요. 0은 전체 시스템을 벤치마크하는 데 유용한데, 측정된 프레임률이 모니터 주사율(refresh rate)에 제한되지 않아 루프에 남은 여유를 느낄 수 있기 때문이에요. `dontclear`를 1로 설정하면 Flip 뒤에 백버퍼가 배경색으로 자동 지워지지 않아요. 옛 그래픽 하드웨어에서는 최대 1밀리초를 아낄 수 있어요.

원문의 예시 결과는 Intel Pentium-4 3.2 Ghz 기계에 NVidia GeForce 7800 GTX 그래픽 카드를 달고 M$-Windows XP SP3를 돌린 경우예요. 각각 256 곱하기 256 노이즈 픽셀인 패치 두 개를 1에서 5 사이 배율로 키우면 다시 그리기 속도가 100 Hz예요. 패치 하나면 196 Hz예요. 각각 128 곱하기 128 노이즈 픽셀인 패치 두 개면 360~380 Hz이고, 패치 하나면 670 Hz예요.

[역주] 원문은 `Scalefactor`, `bufferswaps`, `Ghz`, `NVidia`, `M$-Windows`, `a Intel`로 표기하고, benchmark의 구체적인 의미는 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/NewFastFilteredNoiseDemo.m`이에요.
