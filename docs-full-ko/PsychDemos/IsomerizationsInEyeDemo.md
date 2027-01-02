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

툴박스 루틴을 사용해 광수용체 이성질화(photoreceptor isomerizations)를 계산하는 방법을 보여 줍니다. 이 계산은 사람 눈(human eye)을 대상으로 하며, PR-650으로 측정한 `watts/sr-m^2-wlinterval` 단위의 스펙트럼이나, 상대 스펙트럼(relative spectrum)과 명소시 트롤랜드(photopic troland) 값에서 시작합니다.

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

- `07/08/03 dhb`: `IsomerizationsInDishDemo`를 바탕으로 작성.
- `07/11/03 dhb`: 서브루틴을 통해 데이터를 가져오도록 변경. 적분 시간(integration time) 제거.
- `07/15/03 dhb`: 눈 크기(eye size)를 함수에서 가져오도록 변경.
- `08/14/11 dhb`: 끝부분의 `T_dogrec` 저장 코드 주석 처리. 이 작업이 언제 어디서 수행되는지 주의할 필요가 있지만, 해당 템플릿은 언젠가 유용할 수 있음.
- `03/20/12 dhb`: PTB 3용 캘리브레이션 파일 업데이트.
- `04/09/12 dhb`: 조도(irradiance)에서 트롤랜드(troland)로 변환하는 테스트 추가.
- `04/27/13 dhb`: 더 상세한 주석 추가.
- `7/19/13 dhb`: `PrintPhotoreceptors`를 사용해 `photoreceptors` 구조체 출력.
- `dhb`: 트롤랜드에서 시작하는 구간에 단색광(monochromatic light) 옵션 추가.
- `8/11/13 dhb`: `AborbtanceToAbsorbance` 테스트 추가.
- `dhb`: 흡광도(absorbance)가 직접 제공되는 경우를 보호하도록 처리.
- `05/26/14 dhb`: 전반적인 점검 및 정비.
- `6/10/14 npc, dhb`: `@CalStruct` 객체를 사용해 캘리브레이션 데이터에 접근하도록 수정.
- `7/7/14 dhb`: 지원 루틴이 경로에 존재하는 경우에만 `calStruct` 객체 코드가 실행되도록 조건부 처리.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/IsomerizationsInEyeDemo.m`
