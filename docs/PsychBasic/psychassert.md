# psychassert — 조건 검증 (구형 MATLAB·Octave 호환 `assert`)

> 📘 원문 번역본: [psychassert — 원문 충실 번역](../../docs-full-ko/PsychBasic/psychassert.md)

조건식 `expression`이 참인지 검증하고, 거짓이면 오류를 발생시킵니다. 내장 `assert`를 지원하는 환경에서는 내장 함수를 그대로 호출하고, 없는 환경에서는 자체 구현으로 대체합니다.

## 자주 쓰는 예시

```matlab
psychassert(stimDuration > 0, '자극 제시 시간은 0보다 커야 합니다.');
psychassert(numTrials >= 1, '시행 수(%d)는 1 이상이어야 합니다.', numTrials);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `expression` | 참·거짓을 검증할 조건식 | 필수 |
| `...` | 조건 불만족 시 출력할 오류 메시지 문자열 또는 서식 문자열과 추가 인자 | 선택 |

## 주의할 점

- **에뮬레이션 환경의 `MSG_ID` 제약**: 내장 `assert`가 없는 구형 MATLAB·Octave 환경에서 자체 구현이 동작할 때는 두 번째 인자로 오류 식별자(`MSG_ID`)를 전달하는 형식을 지원하지 않습니다. 단순 메시지 문자열이나 `sprintf` 스타일 서식 문자열 + 가변 인자 형식만 사용합니다.
- 내장 `assert`가 있는 환경에서는 MATLAB 기본 `assert`가 그대로 호출되므로 상세 옵션은 `help assert`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/psychassert](https://psychtoolbox.org/docs/psychassert) · 확인: 2026-12-26 · 관련: [psychlasterror](psychlasterror.md), [psychrethrow](psychrethrow.md)</sub>
