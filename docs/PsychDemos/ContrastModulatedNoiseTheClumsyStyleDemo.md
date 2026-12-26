# ContrastModulatedNoiseTheClumsyStyleDemo — 오래된 그래픽 하드웨어로 대비 변조 노이즈 그리기

- 원문: https://psychtoolbox.org/docs/ContrastModulatedNoiseTheClumsyStyleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

`ContrastModulatedNoiseTheClumsyStyleDemo([noisesize=512] [, staticnoise=0])`는 오래된 그래픽 하드웨어에서 대비가 변조되는 노이즈를 그리는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요. `noisesize` × `noisesize`픽셀 크기의 무작위 노이즈 직사각형 이미지를 만들어 디스플레이에 그려요.

알파 블렌딩 기법으로 노이즈 대비를 실시간으로 바꿔요. 마우스 포인터를 움직여 지름 50픽셀의 "변조 원판"을 끌고 다닐 수 있고, 원판 안 노이즈는 `fgcontrast`, 나머지 이미지는 `bgcontrast` 대비를 가져요. 두 값은 코드 맨 위를 보라고 원문이 안내해요. 왼쪽·오른쪽 방향키로 원판 안 대비를 0.01 단위로 줄이거나 늘리고, 위쪽 방향키로 안쪽 대비를 바깥쪽과 같게 맞추며, ESCAPE 키로 데모를 끝내요.

선택 인자 `staticnoise`를 1로 두면 매 프레임 바뀌는 노이즈 대신 고정된 노이즈 이미지를 그려요. 매 프레임 노이즈 텍스처를 다시 만들 필요가 없어서 더 빨라요.

원리는 표준 Screen 2D 그리기 명령으로 "대비 값 가중치 맵"을 알파 채널에 그리는 거예요. 알파 채널은 0.0부터 1.0까지의 대비 값을 1/256 단계로 담아요. 그다음 고정 대비의 노이즈 텍스처를 프레임버퍼에 그리면, 알파 블렌딩 하드웨어가 알파 채널 값으로 그려진 노이즈 텍스처의 대비를 바꿔 줘요.

하드웨어 요구 사항은 MacOS/X에서 ATI Radeon 8500 이상, NVidia Geforce2 이상이에요. Intel MacBook의 Intel-GMA 950은 안 된다고 적어요.

> [역주] 원문은 NVidia, MacOS/X, MacBookPro처럼 표기해요. 일반적인 NVIDIA, macOS 표기와 달라요.

이 데모는 낡은 그래픽 하드웨어용이라 Psychtoolbox 이미징 파이프라인을 쓸 수 없어요. 이미징 파이프라인을 쓰면 훨씬 우아하고 유연하며 빠른 구현이 가능해요. 여기서는 하드웨어 제약을 최대한 피하려고 다중 패스 방식을 써요. 한계로는 대비 변조가 0.0~1.0으로 제한되고 정확도가 256단계로 제한되는 점, 노이즈 행렬을 일반적인 8비트 256 회색 단계 범위에 맞게 잘라 내면 노이즈 분포가 원하지 않는 방식으로 바뀔 수 있는 점이 있어요. 다중 패스 방식은 꽤 비효율적이라 다시 그리기 속도가 낮아서, 예를 들어 ATI Radeon X1600을 단 빠른 MacBookPro에서도 최대 15fps 정도예요.

최근 그래픽 하드웨어(ATI Radeon X1000 이상, NVidia Geforce 6000 이상)가 있으면 ContrastModulatedNoiseTheElegantStyleDemo를 보라고 안내해요. 그 데모는 이미징 파이프라인을 활용해 자극 프로그래밍을 크게 단순하게 만들고 이 방식의 제약을 거의 모두 없애며, 다시 그리기 속도도 훨씬 높아요.

파일 위치는 `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.m`이에요.
