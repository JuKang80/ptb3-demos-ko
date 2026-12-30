# KbQueueStop — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueStop
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueStop — 키보드 큐로 새 이벤트 전달 중단](../../docs/PsychBasic/KbQueueStop.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
KbQueueStop([deviceIndex])
```

지정한 장치에서 발생하는 새 키보드 이벤트가 큐로 전달되는 것을 중지합니다.

이미 큐에 들어 있는 이벤트에 관한 데이터는 지워지지 않으며 `KbQueueCheck`로 복원할 수 있습니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbQueueStop.m`
