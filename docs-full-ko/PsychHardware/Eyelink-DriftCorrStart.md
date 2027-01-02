# Eyelink('DriftCorrStart') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-DriftCorrStart
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('DriftCorrStart') — 드리프트 보정 시작](../../docs/PsychHardware/Eyelink-DriftCorrStart.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status = ] Eyelink('DriftCorrStart', x, y [,dtype=0][, dodraw=1][, allow_setup=0])
```

드리프트 보정(Drift correction)을 시작하며, `x`와 `y`로 목표(target) 위치를 지정합니다.
선택적 인자 `'dtype'`이 `0`이면 `eyelink_driftcorr_start()` 루틴이 호출됩니다. `'dtype'`이 `1`이면 `do_drift_correct()`가 호출됩니다. 이 경우 `'dodraw'` 인자는 Eyelink 자체가 목표를 그릴지(`1`), 아니면 사용자 코드에 맡길지 선택합니다. `'allow_setup'`을 `1`로 설정하면 ESC 키(ESCape)를 눌렀을 때 Eyelink가 설정(setup) 메뉴로 진입할 수 있습니다. 그렇지 않으면 ESC 키를 누를 때 실행 중인 드리프트 보정을 종료합니다.
