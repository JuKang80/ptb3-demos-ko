# QuestTrials — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestTrials
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestTrials — QUEST 시행 이력을 강도별로 정렬·집계](../../docs/Quest/QuestTrials.md)

---

##### > Psychtoolbox > Quest

```matlab
trial = QuestTrials(q, [binsize])
```

정렬된 강도(intensities) 목록과 반응 빈도(response frequencies)를 반환합니다.

`binsize`를 지정하면 각 강도를 `binsize`의 가장 가까운 배수로 반올림해 집계합니다.

이 함수를 사용해 결과를 출력하는 예시는 다음과 같습니다.

```matlab
t = QuestTrials(q, 0.1);
fprintf(' intensity     p fit         p    trials\n');
disp([t.intensity; QuestP(q, t.intensity-logC); (t.responses(2,:)./sum(t.responses)); sum(t.responses)]');
```

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestTrials.m`
