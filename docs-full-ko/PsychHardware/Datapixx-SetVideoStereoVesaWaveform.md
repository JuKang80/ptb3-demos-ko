# Datapixx('SetVideoStereoVesaWaveform') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoStereoVesaWaveform
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoStereoVesaWaveform') — VESA 3D 커넥터 파형 설정](../../docs/PsychHardware/Datapixx-SetVideoStereoVesaWaveform.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoStereoVesaWaveform', waveform);
```

DATAPixx VESA 3D 커넥터로 전송할 파형(waveform)을 설정합니다. `waveform`은 다음 값 중 하나를 가져야 합니다.

- `0`: VESA 포트가 서드파티 이미터(3rd party emitter)용 일반 L/R 구형파(squarewave)를 구동합니다.
- `1`: VESA 포트가 CrystalEyes 3D 고글용 3DPixx IR 이미터를 구동합니다.
- `2`: VESA 포트가 NVIDIA 3D 고글용 3DPixx IR 이미터를 구동합니다.
- `3`: 특수 경우(SPECIAL CASE): ACTIVE NVIDIA와 함께 사용하는 PROPixx + PROPixx CTRL.

예시는 `DatapixxImagingStereoDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnableVideoStereoBlueline`
