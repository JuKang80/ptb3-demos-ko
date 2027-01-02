# OMLBasicTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OMLBasicTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OMLBasicTest — OpenML 타임스탬핑 기본 정확성 테스트](../../docs/PsychTests/OMLBasicTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
OMLBasicTest([screenid=max][, querystresstest = 0])
```

OpenML 타임스탬핑의 기본 정확성을 테스트합니다.

300회의 연속 `Flip`을 수행하여 `OML_sync_control` 타임스탬핑에 따른 `Flip` 완료 타임스탬프와, 스왑 직후 `GetSecs` 타임스탬프 및 마지막 vblank 타임스탬프를 함께 획득합니다. OpenML 타임스탬핑이 정상적으로 동작한다면 세 타임스탬프가 거의 동일해야 합니다. 즉, vblank와 `Flip` 타임스탬프가 일치하고, `GetSecs` 타임스탬프는 시스템 스케줄링 노이즈와 부하에 따라 `Flip` 타임스탬프보다 아주 약간만 늦어야 합니다.

소수의 이상치를 제외하고도 타임스탬프들이 서로 일치하지 않는다면, OpenML `Flip` 타임스탬핑에 문제가 있을 가능성이 높습니다.

선택적 매개변수 `'querystresstest'`를 `0`보다 큰 값으로 설정하면 `'querystresstest'`초 동안 vblank 카운트 및 타임스탬프 조회에 대한 스트레스 테스트를 실행하고 잠재적인 문제를 보고합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/OMLBasicTest.m`
