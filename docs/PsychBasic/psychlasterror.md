# psychlasterror — 마지막 오류 정보 조회 (구형 MATLAB·Octave 호환)

> 📘 원문 번역본: [psychlasterror — 원문 충실 번역](../../docs-full-ko/PsychBasic/psychlasterror.md)

가장 최근에 발생한 오류 정보를 반환합니다. 환경에서 `lasterror`를 지원하면 `lasterror` 결과를, 지원하지 않으면 구형 `lasterr` 값을 대신 반환합니다.

## 자주 쓰는 예시

```matlab
try
    Screen('Flip', window);
catch
    lastError = psychlasterror;                 % 최근 오류 정보 저장
    sca;
    psychrethrow(lastError);                    % 화면 정리 후 오류 다시 던지기
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 최근 오류 정보(`lasterror` 또는 `lasterr`) 반환 | — |

## 주의할 점

- 구형 MATLAB과 Octave 호환성을 위해 `try-catch` 블록 안에서 `sca` 등으로 화면을 정리한 뒤 `psychrethrow(psychlasterror)` 패턴과 함께 사용합니다.
- `lasterror`를 지원하지 않는 아주 오래된 환경에서는 `lasterr`로 폴백하므로 반환 형식이 다를 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/psychlasterror](https://psychtoolbox.org/docs/psychlasterror) · 확인: 2026-12-26 · 관련: [psychassert](psychassert.md), [psychrethrow](psychrethrow.md)</sub>
