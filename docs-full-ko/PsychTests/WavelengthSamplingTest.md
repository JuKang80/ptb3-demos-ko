# WavelengthSamplingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/WavelengthSamplingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [WavelengthSamplingTest — 파장 표본 형식 변환 테스트](../../docs/PsychTests/WavelengthSamplingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
WavelengthSamplingTest
```

Psychtoolbox에서 파장 샘플링(wavelength sampling)을 표현하는 데에는 세 가지 형식이 사용됩니다.

- `S-format`: 3×1(행) 벡터 `[start step numberSamples]`.
- `wls-format`: 균일한 간격의 파장 목록.
- `struct-format`: `start`, `step`, `numberSamples` 필드를 가진 구조체.

`S-format`은 MATLAB에 구조체가 도입되기 이전부터 쓰였지만 기존 코드에서 널리 사용됩니다. 저수준 변환 루틴이 이 표현들 사이를 변환하며, 특히 `MakeItS`, `MakeItWls`, `MakeItStruct` 루틴은 세 형식 중 어떤 것이든 입력받아 지정된 한 형식을 반환합니다. 파장 형식 정보를 사용하기 전에 이들 중 하나를 호출하면 세 가지 형식 모두와 호환되는 코드를 작성할 수 있습니다.

- `7/11/03 dhb`: 이 테스트 프로그램 작성.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/WavelengthSamplingTest.m`
