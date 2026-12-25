# Datapixx('SetVideoVerticalStereo') — 주사율을 두 배로 해 좌·우 눈 이미지 표시

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoVerticalStereo
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoVerticalStereo', mode(0=NO_STEREO,1=STEREO,2=AUTO));`

주사율(refresh rate)을 두 배로 만들어 연속 프레임에 왼쪽·오른쪽 눈 이미지를 내보내도록 설정해요. Datapixx에는 스테레오 고글을 구동하는 업계 표준 VESA mini-DIN-3 커넥터가 있어요. 고글을 구동하는 가장 쉬운 방법은 왼쪽 눈 이미지가 위쪽에, 오른쪽 눈 이미지가 아래쪽에 들어 있는 비디오 프레임 하나를 Datapixx가 받게 하는 거예요. 그러면 Datapixx가 왼쪽 이미지와 오른쪽 이미지 사이에 수직 동기 신호를 넣어 두 눈 이미지가 원래 주사율(refresh rate)의 두 배로 디스플레이에 차례로 표시돼요. 이 모드에서는 Datapixx가 스테레오 이미지와 정확히 맞도록 VESA 스테레오 포트를 자동으로 구동해요.

`mode` 값은 다음과 같아요.

- 0: NO_STEREO, 일반 동작이에요.
- 1: STEREO, Datapixx가 주사율(refresh rate)을 두 배로 만들고 왼쪽/오른쪽 이미지를 보여 주며 고글을 구동해요.
- 2: AUTO(기본값), 비디오의 수직 해상도가 수평 해상도를 넘으면 Datapixx가 자동으로 STEREO로 전환해요.

수직 스테레오 모드를 쓸 때는 픽셀 간격을 일정하게 유지하려고 세로로 긴 프레임 버퍼를 지정하면 도움이 돼요. 잘 동작하는 예로 원문은 60 Hz에서 800x1243 픽셀 프레임 버퍼를 들어요. Datapixx가 이미지 가운데 43줄에 수직 동기/블랭크를 넣어서 왼쪽 눈과 오른쪽 눈 각각 800x600 이미지가 120 Hz로 나와요. 800x1243 같은 특이한 DVI 해상도를 만드는 유틸리티는 호스트 운영체제에 따라 달라요. 원문 예시는 OS X용 SwitchResX(http://www.madrau.com/indexSRX4.html), Windows용 PowerStrip(http://www.entechtaiwan.com/util/ps.shtm)이고, Linux 사용자는 대개 자기 비디오 드라이버 "mode lines"를 직접 쓸 수 있다고 해요.

원문은 sequencially, it's로 적어요.
[역주] sequentially의 오타예요. it's는 its(소유격)여야 해요.

같이 보기: `SetVideoMode`, `GetVideoStatus`
