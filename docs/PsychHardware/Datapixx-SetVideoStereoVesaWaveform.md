# Datapixx('SetVideoStereoVesaWaveform') — VESA 3D 커넥터 파형 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoStereoVesaWaveform
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoStereoVesaWaveform', waveform);`

DATAPixx VESA 3D 커넥터로 보낼 파형을 설정해요. `waveform` 값은 다음과 같아요.

- 0: VESA 포트가 타사 이미터용으로 곧바로 왼쪽/오른쪽 구형파를 구동해요.
- 1: VESA 포트가 CrystalEyes 3D 고글용 3DPixx IR 이미터를 구동해요.
- 2: VESA 포트가 NVIDIA 3D 고글용 3DPixx IR 이미터를 구동해요.
- 3: 특수한 경우로, ACTIVE NVIDIA와 함께 쓰는 PROPixx + PROPixx CTRL이에요.

예시는 `DatapixxImagingStereoDemo.m`을 보라고 안내해요.

같이 보기: `EnableVideoStereoBlueline`
