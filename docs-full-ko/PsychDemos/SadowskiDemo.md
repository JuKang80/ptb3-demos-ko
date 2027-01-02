# SadowskiDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SadowskiDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SadowskiDemo — 사도프스키 색 잔상 착시 데모](../../docs/PsychDemos/SadowskiDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SadowskiDemo([imgName]);
```

지정된 이미지 파일 `'imgName'`으로 사도프스키 착시(Sadowski illusion)를 시연합니다. `'imgName'`을 생략하면 기본 이미지가 사용됩니다.

데모는 먼저 색 순응(color adaptation) 이미지를 보여 줍니다. 화면 중앙의 응시 십자(fixation cross)를 응시하십시오. 그다음 아무 키나 누르면 데모가 회색조(grayscale only) 검사 이미지를 표시합니다. 놀라운 착시를 경험해 보십시오! 아무 키나 누르면 순응 단계를 반복하고, `ESCape`를 누르면 데모가 종료됩니다. 왼쪽 화살표 키(left cursor key)를 누르면 휘도 이미지 대신 흰색 검사 패치(white test patch)가 표시됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SadowskiDemo.m`
