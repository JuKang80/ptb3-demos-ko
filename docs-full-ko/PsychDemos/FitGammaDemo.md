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

측정된 감마 데이터(measured gamma data)에 여러 함수를 피팅(fit)하기 위해 `FitGamma` 함수를 어떻게 사용할 수 있는지 보여 줍니다.

보통 전체 감마 테이블(full gamma table)을 생성하기 위해 보정(calibration)을 수행하는 스크립트에서 `FitGamma`를 호출합니다.

**참고(NOTE):** `FitGamma`는 MATLAB Optimization Toolbox를 사용합니다.

**참고(NOTE):** 일반적으로 `CalibrateFitGamma` 함수를 통해 호출하기 때문에 `FitGamma`를 직접 쓰는 방식은 이제 다소 구식이 되었습니다. `CalibrateFitGamma`는 더 많은 피팅 옵션을 제공하지만, 보정 구조체(calibration structure)에 더 밀접하게 연동되어 있습니다.

함께 참조(Also see): `RefitCalGamma`, `CalibrateFitGamma`, `FitGamma`.

- `8/7/00 dhb`: 작성함.
- `3/5/05 dhb`: 몇 가지 테스트 추가.
- `6/5/10 dhb`: 여전히 정상 실행되는지 확인하고 소폭 수정함.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/FitGammaDemo.m`
