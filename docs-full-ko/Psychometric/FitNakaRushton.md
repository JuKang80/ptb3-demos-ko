# FitNakaRushton — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitNakaRushton
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitNakaRushton — 대비-반응 데이터에 Naka-Rushton 함수 적합](../../docs/Psychometric/FitNakaRushton.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[params, f] = FitNakaRushton(contrast, response [, params0])
```

데이터에 가장 잘 맞는 매개변수를 찾습니다. 초기 추정치(initial guess)가 좋지 않으면 지역 최솟값(local minima)에 빠질 수 있습니다.

---

### 변경 이력 (History)

- `8/1/05 dhb, pr`: 최초 작성.
- `8/2/07 dhb`: 인자 순서 변경.
- `7/1/21 dhb`: 컴파일러 호환성을 위해 `end` 문 추가. 동작 확인용 예제를 상단에 추가.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FitNakaRushton.m`
