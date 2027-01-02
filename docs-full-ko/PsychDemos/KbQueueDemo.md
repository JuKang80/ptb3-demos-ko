# KbQueueDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbQueueDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbQueueDemo — 키보드 큐 입력 데모](../../docs/PsychDemos/KbQueueDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
% KbQueueDemo([deviceIndex])
```

사용자가 키를 눌렀을 때 이를 감지하는 방법을 보여 줍니다. `KbQueueCheck`, `KbQueueWait`, `KbName`, `KbCheck`, `KbWait`, `GetChar`, `CharAvail`을 참고하십시오.

`KbQueueXXX` 함수들은 `KbCheck`, `KbWait`와 마찬가지로 저수준(low-level) 함수이지만, `GetChar`/`CharAvail`처럼 큐(queue)를 사용하므로 아주 짧은 키 입력 이벤트도 포착할 수 있습니다.

`GetChar`/`CharAvail`과 마찬가지로 `KbQueueXXX` 함수들은 비동기적으로(asynchronously) 사용할 수 있습니다. 큐가 이미 생성되고(`KbQueueCreate` 사용) 시작되어(`KbQueueStart` 사용) 있기만 하면, 코드가 현재 확인하고 있는지 여부와 상관없이 운영체제가 입력을 수집합니다.

`GetChar`/`CharAvail`과 달리 `KbQueueXXX` 함수들은 보조 키(modifier keys)의 단독 누름도 감지할 수 있습니다. 또한 키 입력 시각이 `GetChar`/`CharAvail`이나 `KbCheck`보다 더 정확하며, (`GetChar`/`CharAvail`과 달리) `GetSecs`가 반환하는 것과 동일한 시간 기준(timebase)을 사용합니다.

여기에 포함된 처음 네 가지 데모는 `KbDemo.m`의 데모들과 대응됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/KbQueueDemo.m`
