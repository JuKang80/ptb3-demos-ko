# CIEConeFundamentalsTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CIEConeFundamentalsTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CIEConeFundamentalsTest — CIE 원뿔 기본함수 루틴 검증·예시](../../docs/PsychTests/CIEConeFundamentalsTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
CIEConeFundamentalsTest
```

이 프로그램은 CIE 원추 기본함수(CIE cone fundamentals) 루틴을 테스트하고 그 사용법을 시연합니다.

여기서 목표는 원추 기본함수의 기저 구성 요소들로부터 한 세트의 원추 기본함수를 재현하는 매개변수를 찾는 것입니다. 그렇게 하면 각 구성 요소의 매개변수를 변화시켜 이론적으로 지정된 다양한 원추 기본함수를 얻을 수 있습니다.

이 테스트는 표로 정리된 LMS 흡광도(tabulated LMS absorbances)에서 시작할 경우, CIE 표준이 Stockman/Sharpe 2도 및 10도 기본함수를 매우 훌륭하게 재구성함을 보여 줍니다. 노모그램(nomogram)과 권장 `lambda-max` 값을 사용해 흡광도를 생성할 경우에는 일치도가 다소 덜 완벽합니다. 이 점에 대해서는 `StockmanSharpeNomogram.m`의 주석을 참고하십시오.

여기의 코드는 광수용체(photoreceptors) 매개변수를 설정하고 양자 민감도(quantal sensitivities)를 계산하는 더 일반적인 코드 세트와 밀접하게 관련되어 있으며 이를 사용합니다. 관련 항목:

- `DefaultPhotoreceptors`, `FillInPhotoreceptors`, `PrintPhotoreceptors`, `IsomerizationsInDishDemo`
- `IsomerizationsInEyeDemo`, `ComputeCIEConeFundamentals`
- `ComputeRawConeFundamentals`, `CIEConeFundamentalsFieldSizeTest`

### 변경 이력 (History)

- `8/11/11 dhb`: 작성.
- `8/14/11 dhb`: 약간 정리.
- `12/16/12 dhb`: 간상세포(rods) 테스트 추가.
- `08/10/13 dhb`: 광수용체 구조체 코드와의 통합 개선.
- `03/14/14 dhb`: 비교를 위해 2도 그래프에 Smith-Pokorny 추가.
- `3/31/17 ms`: `adjIndDiffParams` 출력 인자에 대한 문서 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/CIEConeFundamentalsTest.m`
