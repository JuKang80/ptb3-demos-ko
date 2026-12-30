# CharAvail — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CharAvail
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CharAvail — 키보드 문자 이벤트 큐에 대기 중인 문자 확인](../../docs/PsychBasic/CharAvail.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[avail, numChars] = CharAvail
```

`CharAvail`은 키보드 이벤트 큐(keyboard event queue)에 읽을 수 있는 문자가 있는지 여부와, 경우에 따라 큐의 현재 크기를 반환합니다. `"avail"`은 읽을 수 있는 문자가 있으면 `1`, 그렇지 않으면 `0`이 됩니다. `"numChars"`에는 이벤트 큐에 들어 있는 현재 문자 수가 담길 수 있지만, 일부 시스템 구성에서는 빈 값으로 반환되므로 사용 중인 특정 환경에서 직접 테스트해 보지 않았다면 `numChars`가 의미 있는 결과를 제공한다고 의존해서는 안 됩니다.

이 함수의 여러 제약 사항과 주의점을 이해하고, 대개 더 나은 대안들을 확인하려면 `'help ListenChar'`를 주의 깊게 읽어 보세요.

이 루틴은 실제로 이벤트 큐에서 문자를 제거하지는 않습니다. 큐에서 문자를 꺼내어 제거하려면 `GetChar`를 호출합니다.

`GetChar`와 `CharAvail`은 문자 지향적(character-oriented)이며 느린 반면, `KbCheck`와 `KbWait`는 키 누름 지향적(keypress-oriented)이며 빠릅니다. [KbCheck](KbCheck.md)를 참고하세요.

---

### 관련 항목 (See also)

`GetChar`, `ListenChar`, `FlushEvents`, [KbCheck](KbCheck.md), `KbWait`, `KbDemo`, `KbQueueDemo`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/CharAvail.m`
