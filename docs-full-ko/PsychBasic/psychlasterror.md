# psychlasterror — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/psychlasterror
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [psychlasterror — 마지막 오류 정보 조회 (구형 MATLAB·Octave 호환)](../../docs/PsychBasic/psychlasterror.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
psychlasterror
```

MATLAB 7의 `'lasterror'`를 대체하는 함수입니다. 구형 MATLAB 설치 환경과 Octave 포트에서 유용하게 쓰기 위한 것입니다.

사용 중인 MATLAB 설치 환경에서 `'lasterror'` 변수, M 파일 또는 내장 함수가 지원되는 경우, 이 함수는 그 결과를 반환합니다.

그렇지 않은 경우, 이 함수는 대신 구형 `lasterr` 변수를 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/psychlasterror.m`
