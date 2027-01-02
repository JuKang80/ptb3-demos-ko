# IsomerizationsInEyeDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IsomerizationsInEyeDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IsomerizationsInEyeDemo — 사람 눈 광수용체 이성질화 계산 데모](../../docs/PsychDemos/IsomerizationsInEyeDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
IsomerizationsInEyeDemo
```

툴박스 루틴을 사용하여 광수용체 이성질화(photoreceptor isomerizations)를 계산하는 방법을 보여 줍니다. 이 계산은 사람 눈(human eye)을 대상으로 하며, PR-650으로 측정한 `watts/sr-m^2-wlinterval` 단위의 스펙트럼이나, 상대 스펙트럼(relative spectrum)과 명소시 트롤랜드(photopic troland) 값에서 시작합니다.

**참고(NOTE, DHB, 7/19/13):** 이 데모 루틴과 관련 데이터 루틴(`DefaultPhotoreceptors`, `FillInPhotoreceptors`, `PrintPhotoreceptors`)은 CIE 생리학적 원추 기본 함수(CIE physiological cone fundamentals)를 구현하는 최신 코드와 더 잘 통합되어야 하며, 전체 관련 기능에 대한 문서화도 보강될 필요가 있습니다. 다음 항목도 함께 참조하십시오.

- `IsomerizationsInDishDemo`
- `CIEConeFundamentalsTest`
- `ComputeCIEConeFundamentals`
- `ComputeRawConeFundamentals`
- `DefaultPhotoreceptors`
- `FillInPhotoreceptors`
- `PrintPhotoreceptors`
- `RetIrradianceToIsoRecSec`

특히 `photoreceptors` 구조체에 대해 매개변수적 특성을 온전히 갖춘 CIE 원추 기본 함수와 더불어, 결과 좌표가 실제 단위의 이성질화율(isomerization rates)이 되도록 실제 에너지/양자 민감도(energy/quantal sensitivities)를 산출하는 추가 매개변수까지 제공하는 기본값이 마련되어야 합니다. 그 목표에 거의 가까워졌지만, 더 나은 문서화와 정리가 필요합니다.

- `07/08/03 dhb`: `IsomerizationsInDishDemo`를 바탕으로 작성함.
- `07/11/03 dhb`: 서브루틴을 통해 데이터를 가져오도록 변경하고 적분 시간(integration time)을 제거함.
- `07/15/03 dhb`: 함수로부터 안구 크기(eye size)를 가져오도록 변경함.
- `08/14/11 dhb`: 끝부분의 `T_dogrec` 저장 코드를 주석 처리함. 언제 어디서 저장할지 신중해야 하지만, 템플릿이 언젠가 유용할 수 있음.
- `03/20/12 dhb`: PTB 3용으로 보정(cal) 파일 업데이트.
- `04/09/12 dhb`: 조도(irradiance)에서 트롤랜드(troland)로 변환하는 테스트 추가.
- `04/27/13 dhb`: 더 상세한 주석 추가.
- `7/19/13 dhb`: `PrintPhotoreceptors`를 사용하여 `photoreceptors` 구조체를 출력하도록 추가하고, 트롤랜드로 시작하는 섹션에 단색광(monochromatic light) 옵션을 추가함.
- `8/11/13 dhb`: `AborbtanceToAbsorbance` 테스트를 추가하고, 흡광도(absorbance)가 직접 제공되는 경우에 대한 보호 처리를 추가함.
- `05/26/14 dhb`: 점검 및 정비(Dusted off).
- `6/10/14 npc, dhb`: `@CalStruct` 객체를 사용해 보정 데이터에 접근하도록 수정함.
- `7/7/14 dhb`: 지원 루틴이 경로에 존재할 때만 `calStruct` 객체 코드를 실행하도록 조건부 처리함.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/IsomerizationsInEyeDemo.m`
