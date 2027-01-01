# QuestUpdate — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestUpdate
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestUpdate — 시행 결과로 QUEST 이력과 사후 PDF 갱신](../../docs/Quest/QuestUpdate.md)

---

##### > Psychtoolbox > Quest

```matlab
q = QuestUpdate(q, intensity, response)
```

이번 시행의 결과를 반영해 구조체 `q`를 갱신합니다. 시행 이력인 `q.intensity`와 `q.response`는 항상 갱신되지만, `q.pdf`는 `q.updatePdf`가 참(`true`)일 때만 갱신됩니다. 누적된 시행 이력으로부터 `q.pdf`를 처음부터 다시 생성하려면 언제든 `QuestRecompute`를 호출할 수 있습니다.

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestUpdate.m`
