# ChooseKFromN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ChooseKFromN
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ChooseKFromN — 1부터 n 중 중복 없이 k개 정수 뽑기](../../docs/PsychProbability/ChooseKFromN.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
choice = ChooseKFromN(n, k, [unique])
```

`n`개 중에서 서로 다른 정수 `k`개를 선택합니다. `unique`를 생략하거나 `0`으로 지정하면 인덱스가 무작위 순서로 반환됩니다. `unique`가 `1`이면 정렬된 순서로 반환됩니다.

---

### 변경 이력 (History)

- `4/11/94 dhb`: 최초 작성.
- `2/8/98 dhb`: MATLAB 5의 `nchoosek.m`과의 이름 충돌을 피하기 위해 이름 변경.
- `dhb`: 구식 `rand('uniform')` 호출 제거.
- `7/24/04 awi`: 코드 정리(cosmetic).
- `1/29/05 dgp`: 코드 정리(cosmetic).

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/ChooseKFromN.m`
