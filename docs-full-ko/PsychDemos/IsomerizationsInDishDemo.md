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

툴박스 루틴을 사용해 광수용체 이성질화(photoreceptor isomerizations)를 계산하는 방법을 보여 줍니다. 이 계산은 배양 접시 속 망막(retina in a dish) 표본을 대상으로 하므로 망막 이전 흡수(preretinal absorption)는 포함하지 않습니다. 매개변수는 기니피그(Guinea Pig) 망막 기준으로 설정되어 있습니다. `spd_apparatusrel.mat` 파일에는 이 계산의 기준이 되는 빛의 상대 스펙트럼(relative spectrum)이 들어 있습니다.

참고(NOTE, DHB, 7/19/13): 이 데모 루틴과 관련 데이터 루틴(`DefaultPhotoreceptors`, `FillInPhotoreceptors`, `PrintPhotoreceptors`)은 CIE 생리학적 원추세포 기본 감도(CIE physiological cone fundamentals)를 구현하는 최신 코드와 더 잘 통합되어야 하며, 전체 구성도 더 체계적으로 문서화되어야 합니다. 다음 함수들도 함께 참고하십시오.
- `IsomerizationsInDishDemo`
- `CIEConeFundamentalsTest`
- `ComputeCIEConeFundamentals`
- `ComputeRawConeFundamentals`
- `DefaultPhotoreceptors`
- `FillInPhotoreceptors`
- `PrintPhotoreceptors`
- `RetIrradianceToIsoRecSec`

특히 모든 매개변수 구성을 갖춘 CIE 원추세포 기본 감도를 제공하는 `photoreceptors` 구조체 기본값과, 실제 에너지/양자 감도(energy/quantal sensitivities)를 산출해 결과 좌표가 실제 단위의 이성질화율(isomerization rates)이 되도록 하는 추가 매개변수가 마련되어야 합니다. 그 수준에 거의 도달했다고 생각하지만, 더 나은 문서화와 정리가 필요합니다.

### 변경 이력

- `05/06/03 lyin`: 최초 작성.
- `06/26/03 dhb`: 독립 실행 가능하도록 재작성하고 새로운 호출 규약 반영.
- `07/10/03 dhb`: 여러 세부 조정.
- `07/11/03 dhb`: 서브루틴을 통해 데이터를 가져오도록 변경. 적분 시간(integration time) 제거.
- `04/2/13 dhb`: `clear` 처리 변경 및 figure 창 닫기 추가.
- `04/27/13 dhb`: 주석 개선.
- `7/19/13 dhb`: `PrintPhotoreceptors`를 사용해 `photoreceptors` 구조체 출력.
- `8/11/13 dhb`: 흡광도(absorbance)가 직접 제공되는 경우를 보호하도록 처리.
- `05/26/14 dhb`: 전반적인 점검 및 정비.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/IsomerizationsInDishDemo.m`
