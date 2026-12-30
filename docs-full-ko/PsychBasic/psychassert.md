# psychassert — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/psychassert
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [psychassert — 조건 검증 (구형 MATLAB·Octave 호환 `assert`)](../../docs/PsychBasic/psychassert.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
psychassert(expression, ...)
```

MATLAB 7 내장 `assert()`의 대체 함수입니다. 구형 MATLAB 설치 환경과 Octave 포트에서 유용하게 쓰기 위한 것입니다.

사용 중인 MATLAB 설치 환경에서 `assert` 함수가 내장 함수로 지원되는 경우, 이 함수는 내장된 "실제" `assert` 함수를 호출합니다. 사용법 정보는 `"help assert"`를 참고합니다.

사용 중인 MATLAB에 `assert` 함수가 없는 경우, 이 함수는 실제 `assert` 함수를 에뮬레이션하려고 시도합니다. MATLAB의 `assert`와 비교했을 때 자체 `assert` 구현의 유일하게 알려진 제한 사항은 두 번째 인자로 `MSG_ID` 매개변수를 처리할 수 없다는 점입니다. 메시지 문자열만 전달하거나 메시지 서식 문자열과 가변 개수의 인자를 함께 전달하는 방식은 동작합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/psychassert.m`
