# psychrethrow — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/psychrethrow
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [psychrethrow — 저장한 오류 다시 발생 (구형 MATLAB·Octave 호환)](../../docs/PsychBasic/psychrethrow.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
psychrethrow(msg)
```

MATLAB 6.5 내장 `rethrow()`의 대체 함수입니다. 구형 MATLAB 설치 환경과 Octave 포트에서 유용하게 쓰기 위한 것입니다.

사용 중인 MATLAB 설치 환경에서 `rethrow` 함수가 내장 함수로 지원되는 경우, 이 함수는 내장된 "실제" `rethrow` 함수를 호출합니다.

사용 중인 MATLAB에 `rethrow` 함수가 없는 경우, 이 함수는 실제 `rethrow` 함수를 에뮬레이션하려고 시도합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/psychrethrow.m`
