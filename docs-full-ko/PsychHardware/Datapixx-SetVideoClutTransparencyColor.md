# Datapixx('SetVideoClutTransparencyColor') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoClutTransparencyColor
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoClutTransparencyColor') — 투명하게 비칠 CLUT 색상 지정](../../docs/PsychHardware/Datapixx-SetVideoClutTransparencyColor.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoClutTransparencyColor', color);
```

M16 비디오 모드는 `SetVideoClut`으로 색상을 로드하는 오버레이(overlay)를 지원합니다. `SetVideoClutTransparencyColor`는 회색조(greyscale) 이미지가 비쳐 보이도록 허용하는 CLUT 색상을 지정합니다.

`0`–`1` 범위의 RGB 강도를 담은 3요소 배열을 전달하십시오.

예시는 `DatapixxM16Demo`를 참고하십시오.

### 관련 항목 (See also)

`SetVideoMode`, `SetVideoClut`, `EnableVideoClutTransparencyColorMode`
