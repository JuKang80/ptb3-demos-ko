# AlphaImageDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaImageDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaImageDemo — 가우시안 마스크 이미지 블렌딩 데모](../../docs/PsychDemos/AlphaImageDemo.md)

---

##### > Psychtoolbox > PsychDemos > AlphaImageDemo

```matlab
AlphaImageDemo
```

`Screen('DrawTexture')` 명령을 사용하여 커서 위치에 고정된 가우시안 마스크(gaussian masked) 이미지를 표시합니다.

가우시안 투명도 마스크(gaussian transparency mask)로 이미지를 마스킹하여 표시함으로써 OpenGL Alpha 블렌딩(Alpha blending)의 활용 예를 보여 줍니다.

각 프레임에서 먼저 이미지를 그립니다. 그다음 투명도 마스크 역할을 하는 텍스처(Texture)를 이미지 "위"에 그려 선택된 이미지 영역만 남깁니다.

이때 텍스처는 단 두 개만 사용한다는 점에 유의하십시오. 하나는 이미지를 담고, 다른 하나는 마스크를 정의합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`, `DriftDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/AlphaImageDemo/AlphaImageDemo.m`
