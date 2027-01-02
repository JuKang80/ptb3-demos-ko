# FitGammaDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FitGammaDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FitGammaDemo — 측정 감마 데이터에 함수 피팅 데모](../../docs/PsychDemos/FitGammaDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
FitGammaDemo
```

측정된 감마 데이터에 다양한 함수를 피팅(fit)하기 위해 `FitGamma` 함수를 어떻게 사용하는지 보여 줍니다. 보통 전체 감마 테이블(full gamma table)을 생성하는 보정(calibration) 스크립트에서 `FitGamma`를 호출합니다.

**참고(NOTE):** `FitGamma`는 MATLAB Optimization Toolbox를 사용합니다.

**참고(NOTE):** 현재 `FitGamma`는 다소 구식(obsolete)이며, 보통 `CalibrateFitGamma` 함수를 통해 호출합니다. `CalibrateFitGamma`는 더 많은 피팅 옵션을 제공하지만, Psychtoolbox의 보정 구조체(calibration structure)에 더 강하게 결합되어 있습니다.

참고 항목(Also see): `RefitCalGamma`, `CalibrateFitGamma`, `FitGamma`

### 변경 이력

- `8/7/00` (`dhb`): 최초 작성했습니다.
- `3/5/05` (`dhb`): 테스트를 몇 가지 추가했습니다.
- `6/5/10` (`dhb`): 여전히 정상 실행되는지 확인하고 몇 가지 소소한 조정을 반영했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/FitGammaDemo.m`
