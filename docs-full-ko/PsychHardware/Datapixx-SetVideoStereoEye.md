# Datapixx('SetVideoStereoEye') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoStereoEye
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoStereoEye') — VESA 스테레오 커넥터 눈 신호 수동 설정](../../docs/PsychHardware/Datapixx-SetVideoStereoEye.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoStereoEye', eye(1=Left,0=Right));
```

VESA 스테레오 커넥터가 왼쪽 눈(Left) 또는 오른쪽 눈(Right) 신호를 출력하도록 수동으로 설정합니다.

이 함수는 수동 제어가 반드시 필요한 경우를 위해 제공됩니다. 그러나 스테레오 고글(stereo goggles)을 구동하는 훨씬 더 안정적인 방법은 `SetVideoVerticalStereo`를 참고하십시오.

### 관련 항목 (See also)

`SetVideoVerticalStereo`, `GetVideoStatus`
