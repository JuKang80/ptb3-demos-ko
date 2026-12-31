# ClockRandSeed — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ClockRandSeed
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ClockRandSeed — 현재 시각 기반 난수 생성기 시드 초기화](../../docs/PsychProbability/ClockRandSeed.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
[seed, whichGen] = ClockRandSeed([seed], [whichGen])
```

`ClockRandSeed`는 현재 시각 시계(time-of-day clock)나 고해상도 시각, 진정한 난수원(true random number source) 등 "충분히 무작위적인" 다른 난수원을 이용해 난수 생성기의 시드(seed)를 초기화합니다. `seed`를 전달하면 난수원이나 시계 시각 대신 전달된 값이 사용됩니다.

`whichGen`을 사용하면 난수 생성기를 선택적으로 지정할 수 있습니다. 생략하면 MATLAB과 Octave 모두에서 권장되는 메르센 트위스터(Mersenne-Twister)가 사용됩니다.

지원되는 환경에서는 `rng()` 함수가 사용되며, `seed`를 생략하면 `rng('shuffle')`로 호출됩니다. 지원되지 않는 환경에서는 기존의 `rand()`/`randn()` 설정 방식이 사용되며, Octave에서는 `/dev/urandom` 또는 고해상도 시계 시각으로부터 진정한 무작위 초기화를 수행하기 위해 `'reset'`을 사용합니다. MATLAB에서는 기존 방식인 `seed = fix(1e6*sum(clock))`이 사용됩니다.

**참고 (NOTE):** 2017년 MATLAB 문서에는 난수 생성기 선택과 시드 초기화에 관한 문제를 다루는 페이지가 있습니다. `help rand`를 입력한 뒤 Description 섹션 끝에 있는 `"Replace Discouraged Syntaxes of rand and randn"` 안내로 이동해 확인합니다.

### 구버전 MATLAB에서 시드를 재초기화할 때의 주의사항 (For reseeding on old Matlab versions, note the following)

`fix(1e6*sum(clock))`의 배수 `1e6`은 MathWorks에서 제안한 `100`(`help RAND` 참고)보다 큽니다. MathWorks는 `100*sum(clock)`을 제안하지만, 이 방식은 1/100초에 한 번만 시드가 바뀌므로 루프의 여러 반복 동안 같은 시드가 유지될 수 있습니다. 더 큰 배수를 사용하면(시계 해상도에만 의존해) 연속된 두 호출이 서로 다른 시드를 생성할 가능성이 매우 높습니다.

또한 MathWorks의 제안(`help RAND` 참고)과 달리 여기서는 `fix`를 호출합니다. 이는 `rand`와 `randn`의 동작에는 영향을 주지 않지만, 시드를 파일에 정확하게 출력하기 쉽게 해 줍니다. 특정 난수 시드에서 흥미로운 결과가 나왔을 때 해당 실행을 생성한 조건을 재현하고 싶을 수 있습니다. 만약 `1e6*sum(clock)` 시드를 파일에 출력하면 `'%.0f'` 서식이 `rand`가 처리하는 방식과 다르게 반올림하는 경우가 자주 발생합니다.

---

### 관련 항목 (See also)

`rng`, `rand`, `randn`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/ClockRandSeed.m`
