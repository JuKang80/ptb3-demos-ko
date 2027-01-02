# BitsLutStereoDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsLutStereoDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsLutStereoDemo — Bits++ LUT 애니메이션 스테레오 데모](../../docs/PsychHardware/BitsLutStereoDemo.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox > BitsPlusDemos

```matlab
BitsLutStereoDemo
```

미리 계산한 Texture 기반 영상을 표시하면서 별도로 LUT를 애니메이션하고, 동시에 T-Lock 패킷을 사용해 FE-1 고글을 제어하는 데모입니다.

OSX 버전의 Psychtoolbox에서 사용하기 위한 스크립트입니다.

버전 1.0.5, MATLAB Release 14 SP2, OSX 10.3.9 환경에서 테스트되었습니다.

숨겨진 `Screen` 함수인 `'LoadNormalizedGammaTable'`을 사용합니다.

이 데모를 실행하려면 Cambridge Research Systems의 Bits++ 장치가 필요합니다.

일부 코드는 OSX 동영상 데모 등에서 가져왔습니다.

### 변경 이력

- 26/04/2005 ejw: 최초 작성.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusDemos/BitsLutStereoDemo.m`
