# Eyelink('CheckRecording') — 시선 기록 진행 상태 확인

> 📘 원문 번역본: [Eyelink('CheckRecording') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-CheckRecording.md)

EyeLink 트래커가 정상적으로 데이터를 기록 중인지 확인하고, 기록이 중단되었으면 오류 코드를 반환합니다.

## 자주 쓰는 예시

```matlab
errCode = Eyelink('CheckRecording');
if errCode ~= 0
    break;   % 기록 중단 시 시행 루프 탈출
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `error` *(반환)* | 기록 상태 코드(`0`=정상 기록 중, `ABORT_EXPT`=링크 끊김, `TRIAL_ERROR`=그 밖의 비기록 상태) | — |

## 주의할 점

- 기록이 중단된 경우 내부적으로 `record_abort_hide()`를 호출하며, 시행이 중단되면 기록 중단 메뉴를 처리합니다.
- 시행 루프 안에서 주기적으로 호출해 트래커 연결 끊김이나 중단 이벤트를 감지합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-CheckRecording](https://psychtoolbox.org/docs/Eyelink-CheckRecording) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('StartRecording')](Eyelink-StartRecording.md), [Eyelink('Stoprecording')](Eyelink-Stoprecording.md)</sub>
