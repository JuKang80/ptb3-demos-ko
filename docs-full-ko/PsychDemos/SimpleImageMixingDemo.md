# SimpleImageMixingDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleImageMixingDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleImageMixingDemo — 셰이더로 두 이미지 모핑하기](../../docs/PsychDemos/SimpleImageMixingDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SimpleImageMixingDemo([morphType=gaussian][, showMaskOnly=0])
```

비균일 투명도 패턴(non-uniform transparency pattern)을 사용해 두 이미지/텍스처를 앞뒤로 모핑(morph)하는 간단한 셰이더 사용 데모입니다(여기서는 가우시안(gaussian)과 좌우 램프(left-to-right ramp)로 예시를 보여 주지만, 사실상 어떤 투명도 마스크든 사용할 수 있습니다).

### 입력 (INPUTS)

- `morphType`: 문자열로 `'gaussian'` 또는 `'ramp'` 중 하나입니다.
- `showMaskOnly`: 마스크만 볼지(`1`), 결과 모핑을 볼지(`0`) 선택합니다.

Mario Kleiner의 `ImageMixingTutorial.m`을 바탕으로 제작되었습니다.

작성자: Natalia Zaretskaya (`25 Nov 2014`)

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SimpleImageMixingDemo.m`
