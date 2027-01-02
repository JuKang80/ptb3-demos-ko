# IsomerizationsInDishDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IsomerizationsInDishDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IsomerizationsInDishDemo — 접시 속 망막 광수용체 이성질화 계산 데모](../../docs/PsychDemos/IsomerizationsInDishDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
IsomerizationsInDishDemo
```

툴박스 루틴을 사용하여 광수용체 이성질화(photoreceptor isomerizations)를 계산하는 방법을 보여 줍니다. 이 계산은 접시 속 망막(retina in a dish)으로 이루어진 망막 표본을 대상으로 하므로, 망막 전 흡수(preretinal absorption)는 포함하지 않습니다. 매개변수는 기니피그(Guinea Pig) 망막에 맞게 설정되어 있습니다. `spd_apparatusrel.mat` 파일에는 이 계산의 기준이 되는 빛의 상대 스펙트럼(relative spectrum)이 들어 있습니다.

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

- `05/06/03 lyin`: 작성함.
- `06/26/03 dhb`: 독립 실행 가능하도록 재작성하고 새 호출 규약을 적용함.
- `07/10/03 dhb`: 여러 세부 조정.
- `07/11/03 dhb`: 서브루틴을 통해 데이터를 가져오도록 변경하고 적분 시간(integration time)을 제거함.
- `04/2/13 dhb`: `clear` 호출을 수정하고 Figure 창들을 닫도록 변경함.
- `04/27/13 dhb`: 주석 개선.
- `7/19/13 dhb`: `PrintPhotoreceptors`를 사용하여 `photoreceptors` 구조체를 출력하도록 추가함.
- `8/11/13 dhb`: 흡광도(absorbance)가 직접 제공되는 경우에 대한 보호 처리 추가.
- `05/26/14 dhb`: 점검 및 정비(Dusted off).

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/IsomerizationsInDishDemo.m`
