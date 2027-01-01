# NormalROC — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NormalROC
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NormalROC — 두 정규분포의 ROC 곡선 해석적 생성](../../docs/Psychometric/NormalROC.md)

---

##### > Psychtoolbox > Psychometric

```matlab
ROC = NormalROC(logbetas,us,vars,un,varn)
```

주어진 매개변수로 ROC 곡선을 계산합니다. 속도를 위해 해석적으로(analytically) 계산합니다.

여기서 핵심은 `log(l(x)) > logbetas`를 만족하는 `x` 값들을 구하는 것입니다. 분산이 서로 다를 때는 서로 분리된 두 영역이 생길 수 있습니다. 구별되는 경우의 수가 그리 많지 않으므로 기본적으로 전수 조사(brute force) 방식으로 처리합니다.

이 루틴은 면밀하게 테스트되지 않았으며 오류가 포함되어 있을 수 있습니다.

---

### 변경 이력 (History)

- `xx/xx/xx dhb`: 최초 작성.
- `10/4/00 dhb`: 이 루틴과 일부 몬테카를로(Monte Carlo) 시뮬레이션 결과 간의 불일치에 일부 근거하여 버그 가능성에 대한 주의 문구 추가.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/NormalROC.m`
