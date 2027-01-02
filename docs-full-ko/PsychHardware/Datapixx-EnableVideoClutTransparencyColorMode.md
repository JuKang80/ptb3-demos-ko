# Datapixx('EnableVideoClutTransparencyColorMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableVideoClutTransparencyColorMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableVideoClutTransparencyColorMode') — CLUT 오버레이 투명색 켜기](../../docs/PsychHardware/Datapixx-EnableVideoClutTransparencyColorMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableVideoClutTransparencyColorMode');
```

M16 비디오 모드는 `SetVideoClut`으로 색상을 불러오는 오버레이(overlay)를 지원합니다. 이 함수는 하나의 CLUT 색상을 투명색으로 지정하여 아래의 M16 픽셀이 비쳐 보이도록 허용합니다.

이 기능은 콘솔에는 오버레이 정보를 표시하고 주 실험 디스플레이에는 아래의 자극만 표시하는 듀얼 디스플레이(dual-display) 환경에서 사용할 수 있습니다.

예시는 `DatapixxM16Demo`를 참고하십시오.

### 관련 항목 (See also)

`DisableVideoClutTransparencyColorMode`, `SetVideoMode`, `SetVideoClut`, `SetVideoClutTransparencyColor`
