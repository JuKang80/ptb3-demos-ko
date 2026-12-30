# CharAvail — 키보드 문자 이벤트 큐에 대기 중인 문자 확인

> 📘 원문 번역본: [CharAvail — 원문 충실 번역](../../docs-full-ko/PsychBasic/CharAvail.md)

키보드 이벤트 큐에 읽어 들일 수 있는 문자가 있는지 여부(`avail`)와 대기 중인 문자 수(`numChars`)를 확인합니다.

## 자주 쓰는 예시

```matlab
[isAvail, numChars] = CharAvail;                % 큐에 읽을 문자가 있는지 확인
if isAvail
    typedChar = GetChar;                        % 큐에서 문자 꺼내 읽기
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 문자 이벤트 큐 상태 조회 | — |

반환값 `avail`은 큐에 문자가 있으면 `1`, 없으면 `0`이며, `numChars`는 큐에 쌓인 문자 수(일부 시스템 구성에서는 빈 값)를 돌려줍니다.

## 주의할 점

- `CharAvail`은 큐를 확인만 하고 문자를 제거하지 않습니다. 큐에서 문자를 꺼내려면 `GetChar`를 호출합니다.
- `numChars`는 일부 시스템 구성에서 빈 값(`[]`)으로 반환되므로 현재 환경에서 직접 확인하지 않았다면 `numChars` 값에 의존하지 않습니다.
- `CharAvail`과 `GetChar`는 문자 지향 방식이라 느리며 여러 제약이 있습니다(`help ListenChar` 참고). 빠른 키 입력 감지와 정밀 반응시간 측정에는 `KbCheck`나 `KbWait`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CharAvail](https://psychtoolbox.org/docs/CharAvail) · 확인: 2026-12-25 · 관련: [GetChar](GetChar.md), [ListenChar](ListenChar.md), [FlushEvents](FlushEvents.md), [KbCheck](KbCheck.md), [KbWait](KbWait.md), [KbDemo](../PsychDemos/KbDemo.md), [KbQueueDemo](../PsychDemos/KbQueueDemo.md)</sub>
