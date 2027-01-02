# Datapixx('SetPropixx3DCrosstalkLR') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixx3DCrosstalkLR
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixx3DCrosstalkLR') — PROPixx 3D 왼쪽→오른쪽 크로스토크 설정](../../docs/PsychHardware/Datapixx-SetPropixx3DCrosstalkLR.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixx3DCrosstalkLR', crosstalk);
```

관측된 3D 왼쪽 -> 오른쪽 눈 크로스토크(crosstalk) 값을 설정합니다(범위 `0`–`1`). PROPixx는 오른쪽 눈 영상에서 왼쪽 눈 영상의 이 비율만큼을 차감합니다. 이를 통해 3D 응용 프로그램에서 대부분의 오른쪽 눈 크로스토크가 제거됩니다.

이 기능은 `RB3D` 시퀀서 모드에서만 동작합니다.

### 관련 항목 (See also)

`SetPropixx3DCrosstalkRL`, `SetPropixx3DCrosstalk`, `GetVideoStatus`
