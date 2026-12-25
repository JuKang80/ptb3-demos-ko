# Datapixx('EnableVideoClutTransparencyColorMode') — CLUT 투명색 모드 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoClutTransparencyColorMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableVideoClutTransparencyColorMode');`

M16 비디오 모드는 `SetVideoClut`로 색상을 불러오는 오버레이를 지원해요. 이 함수는 CLUT 색상 하나가 투명함을 나타내게 해서, 그 아래 M16 픽셀이 비쳐 보이게 해요.

이 기능은 이중 디스플레이 환경에서 쓸 수 있어요. 오버레이 정보는 콘솔에 표시하고, 주 검사 디스플레이에는 아래 자극만 표시하는 식이에요.

예제는 `DatapixxM16Demo`를 보세요.

같이 보기: `DisableVideoClutTransparencyColorMode`, `SetVideoMode`, `SetVideoClut`, `SetVideoClutTransparencyColor`
