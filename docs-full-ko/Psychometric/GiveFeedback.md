# GiveFeedback — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GiveFeedback
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GiveFeedback — 정오답 청각 비프 피드백 재생](../../docs/Psychometric/GiveFeedback.md)

---

##### > Psychtoolbox > Psychometric

```matlab
GiveFeedback(correct)
```

응답의 정오 여부에 대해 청각 피드백을 제공합니다. 정답이면 비프음 1회, 오답이면 비프음 2회를 재생합니다. 일부 연구실(예: dgp)에서는 정답일 때 짧은 비프음, 오답일 때 무음을 선호합니다. 이 동작을 지원하도록 이 루틴에 플래그를 쉽게 추가할 수 있습니다.

---

### 변경 이력 (History)

- `3/5/97 dhb`: 최초 작성.
- `1/25/00 emw`: 플랫폼 조건 분기 추가.
- `3/8/2000 dgp`: 플랫폼 조건 분기 수정.
- `4/14/00 dhb`: Windows용 `Snd` 호출 수정.
- `4/13/02 dgp`: 구식 `SndPlay` 호출 제거. 두 플랫폼 모두에서 `Snd`를 직접 호출하도록 변경. 기본값이 플랫폼에 따라 다르므로 샘플레이트(sample rate)를 명시하는 것이 중요함.
- `11/15/03 dhb`: 반환하기 전에 소리 재생이 완료될 때까지 대기하도록 수정. 그렇게 하지 않으면 호출 루틴에서 `Snd('Close')`를 호출할 때 문제가 발생했음.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/GiveFeedback.m`
