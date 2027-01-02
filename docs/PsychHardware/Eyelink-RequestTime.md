# Eyelink('RequestTime') — 트래커 시간 갱신 요청 보내기

> 📘 원문 번역본: [Eyelink('RequestTime') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-RequestTime.md)

트래커에 현재 시간 정보 갱신을 요청하는 신호를 전송합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('RequestTime');
if status == 0
    WaitSecs(0.05);
    trackerTime = Eyelink('ReadTime');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 전송 결과(`0`=성공, 그 외=링크 오류 코드, 선택 반환값) | — |

## 주의할 점

- 비동기 요청이므로 응답 값은 이후 `Eyelink('ReadTime')`으로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-RequestTime](https://psychtoolbox.org/docs/Eyelink-RequestTime) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('ReadTime')](Eyelink-ReadTime.md), [Eyelink('TrackerTime')](Eyelink-TrackerTime.md), [Eyelink('TimeOffset')](Eyelink-TimeOffset.md)</sub>
