# RandLim — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/RandLim
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [RandLim — 지정 범위의 균등분포 실수 난수 배열 생성](../../docs/PsychProbability/RandLim.md)

---

##### > Psychtoolbox > PsychProbability

하한 `LOWER`와 상한 `UPPER`를 갖는 균등분포(uniform distribution)에서 추출한 의사난수(pseudo-random) 값을 반환합니다. `LOWER`와 `UPPER`는 `rand(N)`이 생성하는 것과 같은 형태의 행렬일 수도 있습니다.

`N`은 출력의 차원을 지정하는 벡터입니다.

- `N = [3]`: `3x3` 행렬을 생성합니다.
- `N = [1,3]`: `1x3` 행렬을 생성합니다.
- `N = [17,1,3]`: `17x1x3` 행렬을 생성합니다.

`LOWER`와 `UPPER`에는 어떤 숫자든 사용할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/RandLim.m`
