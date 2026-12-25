# Datapixx('SetVideoClutTransparencyColor') — 투명하게 비칠 CLUT 색상 지정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoClutTransparencyColor
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoClutTransparencyColor', color);`

M16 비디오 모드는 `SetVideoClut`로 색상을 불러오는 오버레이를 지원해요. `SetVideoClutTransparencyColor`는 회색조 이미지가 비쳐 보이게 하는 CLUT 색상을 지정해요.

0~1 범위의 RGB 강도를 담은 3개 원소 배열을 넘기세요.

예제는 `DatapixxM16Demo`를 보세요.

같이 보기: `SetVideoMode`, `SetVideoClut`, `EnableVideoClutTransparencyColorMode`
