# AlphaTimes — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaTimes
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaTimes — 이미지 행렬과 알파 값 원소별 곱셈](../../docs/PsychAlphaBlending/AlphaTimes.md)

---

##### > Psychtoolbox > PsychAlphaBlending

```matlab
matProduct = AlphaTimes(mat1, alpha)
```

`Screen` 알파 블렌딩과 동일한 방식으로 이미지 행렬과 알파의 곱(원소별 곱셈 후 반올림)을 계산합니다. 인자 `'alpha'`는 스칼라(scalar)이거나 알파 평면(alpha plane)일 수 있습니다. 알파 평면인 경우 인자 `'mat'`과 동일한 x, y 차원을 가져야 합니다.

---

### 관련 항목 (See also)

`AlphaSum`, `PsychAlphaBlending`

- 원문 파일 경로: `Psychtoolbox/PsychAlphaBlending/AlphaTimes.m`
