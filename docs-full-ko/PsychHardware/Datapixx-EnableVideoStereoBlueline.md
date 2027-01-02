# Datapixx('EnableVideoStereoBlueline') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoStereoBlueline
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableVideoStereoBlueline') — 스테레오 블루라인 코드 해석 켜기](../../docs/PsychHardware/Datapixx-EnableVideoStereoBlueline.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableVideoStereoBlueline');
```

맨 아래 래스터 라인(bottom raster line)이 VESA 3D 좌안/우안 코드로 해석되도록 활성화합니다.

해당 라인의 왼쪽 1/4이 파란색 또는 흰색이고 나머지 부분이 검은색이면, 그 프레임은 좌안(left-eye) 데이터를 담고 있는 것으로 해석됩니다. 라인의 왼쪽 3/4이 파란색 또는 흰색이고 나머지 부분이 검은색이면, 그 프레임은 우안(right-eye) 데이터를 담고 있는 것으로 해석됩니다.

예시는 `ImagingStereoDemo.m`을 참고하십시오. `ImagingStereoDemo(1,1)`로 호출합니다.

### 관련 항목 (See also)

`DisableVideoStereoBlueline`, `SetVideoStereoVesaWaveform`
