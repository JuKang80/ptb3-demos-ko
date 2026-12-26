# ContrastModulatedNoiseTheElegantStyleDemo — 이미징 파이프라인으로 대비 변조 노이즈 그리기

- 원문: https://psychtoolbox.org/docs/ContrastModulatedNoiseTheElegantStyleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

`ContrastModulatedNoiseTheElegantStyleDemo([noisesize=512] [, staticnoise=0])`는 Psychtoolbox 이미징 파이프라인과 고정밀 프레임버퍼를 써서 최신 그래픽 하드웨어에서 대비가 변조되는 노이즈를 효율적으로 그리는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요. `noisesize` × `noisesize`픽셀 크기의 무작위 노이즈 직사각형 이미지를 만들어 디스플레이에 그려요.

알파 블렌딩 기법으로 노이즈 대비를 실시간으로 바꿔요. 마우스 포인터를 움직여 지름 50픽셀의 "변조 원판"을 끌고 다닐 수 있고, 원판 안 노이즈는 `fgcontrast`, 나머지 이미지는 `bgcontrast` 대비를 가져요. 두 값은 코드 맨 위를 보라고 원문이 안내해요. 왼쪽·오른쪽 방향키로 원판 안 대비를 0.01 단위로 줄이거나 늘리고, 위쪽 방향키로 안쪽 대비를 바깥쪽과 같게 맞추며, ESCAPE 키로 데모를 끝내요.

선택 인자 `staticnoise`를 1로 두면 매 프레임 바뀌는 노이즈 대신 고정된 노이즈 이미지를 그려요. 매 프레임 노이즈 텍스처를 다시 만들 필요가 없어서 더 빨라요.

원리는 표준 Screen 2D 그리기 명령으로 "대비 값 가중치 맵"을 알파 채널에 그리는 거예요. 알파 채널은 0.0부터 1.0까지의 대비 값을 담아요. 그다음 고정 대비의 노이즈 텍스처를 프레임버퍼에 그리면, 알파 블렌딩 하드웨어가 알파 채널 값으로 그려진 노이즈 텍스처의 대비를 바꿔 줘요.

하드웨어 요구 사항은 ATI Radeon X-1000 이상, NVidia Geforce 6000 이상이에요. 원문은 최대의 재미를 위해 Radeon HD2000/3000/…이나 Geforce-8000/9000/… 하드웨어를 권해요.

> [역주] 원문은 NVidia, MacOS/X, Geforce처럼 표기해요. 일반적인 NVIDIA, macOS, GeForce 표기와 달라요.

표준 2D 그리기 명령에서 허용되는 대비 값은 MacOS/X에서는 0.0~1.0으로 제한되지만, MS-Windows나 GNU/Linux에서는 제한이 없어요. 정밀도는 16bpc float로 설정돼서 소수점 아래 약 3자리, 즉 구분 가능한 단계가 1024개 정도예요. 가장 최근의 ATI HD-2000과 NVidia Geforce 8000 하드웨어에서는 코드 한 줄을 바꿔 이 한계를 32bpc float, 즉 6.5자리나 약 800만 단계까지 올릴 수 있다고 적어요.

파일 위치는 `Psychtoolbox/PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.m`이에요.
