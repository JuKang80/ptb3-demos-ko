# psychrethrow — 저장한 오류 다시 발생 (구형 MATLAB·Octave 호환)

> 📘 원문 번역본: [psychrethrow — 원문 충실 번역](../../docs-full-ko/PsychBasic/psychrethrow.md)

`catch` 블록에서 받아 둔 오류 정보를 다시 발생시킵니다. 환경에서 내장 `rethrow`를 지원하면 이를 호출하고, 지원하지 않는 구형 MATLAB이나 Octave에서는 자체 에뮬레이션으로 오류를 던집니다.

## 자주 쓰는 예시

```matlab
try
    Screen('Flip', window);
catch
    lastError = psychlasterror;                 % 최근 오류 정보 저장
    sca;                                        % 오류 재발생 전 열린 창 정리
    psychrethrow(lastError);                    % 저장한 오류 다시 던지기
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `msg` | 다시 발생시킬 오류 정보 (`psychlasterror` 반환값 또는 `MException` 객체 등) | 필수 |

## 주의할 점

- 실험 중 오류가 나면 `try-catch` 블록에서 `sca`나 `ListenChar(0)`으로 화면·입력을 먼저 정리한 뒤 `psychrethrow(psychlasterror)`로 원본 오류를 다시 띄우는 패턴이 표준입니다.
- 내장 `rethrow`가 없는 아주 오래된 환경에서는 단순 폴백(`error`)으로 동작하므로 원본 스택 추적이 일부 생략될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/psychrethrow](https://psychtoolbox.org/docs/psychrethrow) · 확인: 2026-12-26 · 관련: [psychlasterror](psychlasterror.md), [psychassert](psychassert.md)</sub>
