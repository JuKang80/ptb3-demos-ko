# Datapixx('EnableVideoStereoBlueline') — 맨 아래 래스터 줄을 VESA 3D 눈 코드로 해석

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoStereoBlueline
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableVideoStereoBlueline');`

맨 아래 래스터 줄을 VESA 3D 왼쪽/오른쪽 눈 코드로 해석하게 켜요. 줄의 왼쪽 1/4이 파란색이나 흰색이고 나머지가 검은색이면 그 프레임은 왼쪽 눈 데이터를 담은 것으로 해석돼요. 줄의 왼쪽 3/4이 파란색이나 흰색이고 나머지가 검은색이면 그 프레임은 오른쪽 눈 데이터를 담은 것으로 해석돼요.

예시는 `ImagingStereoDemo.m`을 보라고 하고, `ImagingStereoDemo(1,1)`로 호출하라고 안내해요.

같이 보기: `DisableVideoStereoBlueline`, `SetVideoStereoVesaWaveform`
