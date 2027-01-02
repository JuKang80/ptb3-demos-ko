# FitConeFundamentalsTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitConeFundamentalsTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitConeFundamentalsTest — 광색소 노모그램으로 CIE 원뿔 기본함수 적합 탐색](../../docs/PsychTests/FitConeFundamentalsTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
FitConeFundamentalsTest
```

이 프로그램은 `lambdaMax`를 변화시키면서 다양한 광색소 노모그램(photopigment nomograms)으로 CIE 원추 기본함수(CIE cone fundamentals)를 얼마나 잘 적합(fit)할 수 있는지 탐색할 수 있게 해 줍니다.

DHB의 메모. 이 문제를 한동안 검토한 끝에 내린 결론은, CIE 기본함수의 맥락에서 현재 최선의 접근법은 StockmanSharpe 노모그램과 그 공칭(nominal) `lambdaMax` 값을 사용하는 것이라는 점입니다. 2도 CIE 기본함수에 대한 적합이 완벽하지는 않지만 꽤 양호합니다. 공칭 노모그램 적합으로 생성된 결과 사이의 편차는 기본함수 자체에 대한 우리의 확실성 수준과 비교하면 아마 작을 것이라고 생각합니다(이는 직관이지만, 예를 들어 Stockman-Sharpe와 Smith-Pokorny 기본함수 사이의 차이와 비교하면 이 편차는 작습니다). 예를 들어 적합 시 ser/ala 다형성(polymorphism)을 명시적으로 고려해 더 나은 노모그램을 개발해 볼 수도 있겠지만, 로그 파장 축을 따라 광색소 흡광도 모양이 일정하다는 편리한 가정을 유지하려는 경우에는 그것이 더 나을지 확신하기 어렵습니다.

구성 요소들로부터 기본함수를 정말로 정밀하게 적합하고자 한다면, `lambdaMax` 값뿐만 아니라 다양한 밀도(densities)에 대해서도 함께 탐색하는 것이 아마 올바른 방법일 것입니다.

### 변경 이력 (History)

- `8/11/11 dhb`: 작성.
- `8/14/11 dhb`: 정리 및 주석 추가.
- `8/10/13 dhb`: 메모 몇 가지 추가.
- `12/4/20 mk`: Octave 지원 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/FitConeFundamentalsTest.m`
