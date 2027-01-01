# ComputeNakaRushton — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ComputeNakaRushton
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ComputeNakaRushton — Naka-Rushton 대비 반응 함수 계산](../../docs/Psychometric/ComputeNakaRushton.md)

---

##### > Psychtoolbox > Psychometric

```matlab
[response] = ComputeNakaRushton(params, contrast)
```

전달된 대비(contrast) 벡터에 대해 Naka-Rushton 함수를 계산합니다. 전달된 `params` 벡터의 길이에 따라 서로 다른 여러 형태로 계산할 수 있습니다.

`length(params) == 2`:
```matlab
sigma = params(1)
n = params(2)
response = contrast^n/[contrast^n + sigma^n]
```

`length(params) == 3`:
```matlab
Rmax = params(1)
sigma = params(2)
n = params(3)
response = Rmax*[contrast^n]/[contrast^n + sigma^n]
```

`length(params) == 4`:
```matlab
Rmax = params(1)
sigma = params(2)
n = params(3)
m = params(4)
response = Rmax*[contrast^n]/[contrast^m + sigma^m]
```

---

### 변경 이력 (History)

- `8/1/05 dhb, pr`: `FitLightnessOrient` 버전을 바탕으로 작성.
- `8/2/07 dhb`: `params` 길이에 따라 여러 형태를 계산할 수 있도록 재작성.
- `12/5/10 dhb`: 주석 보강 및 입력 길이 오류 검사 추가.
- `9/23/13 dhb`: 심각한 버그 수정. 주석에 적힌 수식대로 계산되지 않고 있었으며 언제 유입되었는지 불명확함. 분자의 `contrast`를 `n`제곱하기 전에 `sigma`로 나누고 있던 문제를 수정함.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/ComputeNakaRushton.m`
