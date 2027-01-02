# MouseTraceDemo2 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MouseTraceDemo2
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MouseTraceDemo2 — 프레임버퍼 유지 마우스 궤적 그리기 데모](../../docs/PsychDemos/MouseTraceDemo2.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
MouseTraceDemo2
```

마우스로 곡선을 그립니다. `MouseTraceDemo`와 동일하지만, `Screen('Flip')`에 플립 이후 프레임버퍼를 지우지 말라고 요청합니다. 이렇게 하면 매 프레임마다 전체 마우스 궤적을 다시 그릴 필요가 없습니다.

최적의 성능을 위해 `PsychImaging`을 통해 이미징 파이프라인(imaging pipeline)을 사용합니다.

참고 항목(See also): `PsychDemos`, `MouseTraceDemo`, `GetMouse`.

### 변경 이력 (HISTORY)

- `4/23/05 mk`: `MouseTraceDemoOSX`에서 파생되었습니다. 매 `Flip`마다 이전의 전체 마우스 궤적을 다시 그리지 않도록 `Flip`의 새로운 `"Don't clear"` 모드를 사용합니다 → 더 빠릅니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MouseTraceDemo2.m`
