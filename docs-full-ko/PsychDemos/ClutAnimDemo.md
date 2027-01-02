# ClutAnimDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ClutAnimDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ClutAnimDemo — CLUT 애니메이션 격자 데모](../../docs/PsychDemos/ClutAnimDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
ClutAnimDemo([method=2])
```

`Screen('LoadNormalizedGammaTable')` 명령 또는 `PsychImaging()` 기반 CLUT 애니메이션 지원을 사용하여 CLUT 애니메이션으로 움직이는 격자(animated grating)를 표시합니다.

CLUT 애니메이션은 애니메이션을 구현하는 아주 오래된 기법으로, 오늘날에는 극소수의 사용 사례에서만 필요하거나 최선의 선택이 됩니다. 이를 주된 방법으로 선택하기 전에 다시 한 번 생각해 보십시오. 동작할 수는 있지만 비효율적이고, (`method` 2를 제외하면) 타이밍 영역에서 신뢰성이 떨어질 수 있으며, 대개의 경우 적절한 최신 방식보다 사용하기 훨씬 번거롭고 유연하지 못합니다.

- `method`를 `0`으로 설정하면 하드웨어 감마 테이블이 즉시 갱신됩니다.
- `1`로 설정하면 `Screen('Flip')`과 동기화하여 하드웨어 감마 테이블을 갱신합니다(더 정확히는 동기화를 시도합니다). 동기화가 보장되지는 않으며, 동기화를 달성하기 위해 최선의 노력을 기울일 뿐입니다.
- 기본값인 `2`로 설정하면 하드웨어 감마 테이블을 갱신하는 대신 Psychtoolbox 이미지 처리 파이프라인(image processing pipeline)을 사용하여 CLUT 애니메이션을 구현합니다. 타이밍 정밀도 측면에서 유일하게 신뢰할 수 있는 방법이며, MS-Windows에서 동작하는 유일한 방법이기도 합니다. 다만 최신 그래픽 하드웨어와 약간의 추가 연산 시간이 필요합니다.

대부분의 사용 사례에서는 `method` 2가 권장되며, `method` 0이 가장 신뢰성이 낮습니다.

참고 항목(see also): `PsychDemos`, `PsychImaging`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ClutAnimDemo.m`
