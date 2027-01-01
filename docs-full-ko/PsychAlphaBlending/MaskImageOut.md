# MaskImageOut — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MaskImageOut
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MaskImageOut — 0 픽셀은 불투명하게, 나머지 영역은 투명하게 마스킹](../../docs/PsychAlphaBlending/MaskImageOut.md)

---

##### > Psychtoolbox > PsychAlphaBlending

```matlab
mMasked = MaskImageOut(m [,alphaIn])
```

이미지 행렬 `m`을 입력받아 동일한 이미지를 담되 알파 값이 조정된 `nMasked`를 반환합니다. `MaskImageOut`은 값이 `0`인 픽셀에는 완전 불투명(full opacity)을 설정하고, `0`이 아닌 픽셀에는 완전 투명(full transparency)을 설정합니다.

선택적 `alphaIn` 인자를 지정하면 `MaskImageIn`은 값이 `0`인 픽셀에 완전 불투명(`255`) 대신 `alphaIn` 불투명도를 설정합니다.

---

### 관련 항목 (See also)

`SetImageAlpha`, `MaskImageIn`, `AlphaDemo`

- 원문 파일 경로: `Psychtoolbox/PsychAlphaBlending/MaskImageOut.m`
