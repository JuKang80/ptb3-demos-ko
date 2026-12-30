# PsychComputeSHA — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychComputeSHA
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychComputeSHA — 문자열의 SHA 해시 계산](../../docs/PsychBasic/PsychComputeSHA.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
hash = PsychComputeSHA(msg [, shaId='256'])
```

문자열의 SHA 해시를 반환합니다.

이 함수는 GNU/Octave의 내장 `hash()` 함수를 사용하거나, 해당 함수가 없는 경우(예: MATLAB 또는 구버전 Octave)에는 동일한 작업을 다소 덜 효율적인 방식으로 수행하기 위해 Java의 `MessageDigest` 해싱 클래스로 대체(fallback)합니다.

`'msg'`는 해시를 계산하여 반환할 대상 문자열이어야 합니다.

`'shaId'`는 지원하는 SHA 함수 중 하나를 선택하는 숫자로 구성된 선택적 문자열입니다. 생략하면 기본값은 SHA-256, 즉 `shaId == '256'`입니다.

현재 Octave와 MATLAB 모두에서 지원하는 `'shaId'` 값은 다음과 같습니다.

`'1'`, `'224'`, `'256'`, `'384'`, `'512'`

계산된 SHA 해시가 담긴 문자열을 `'hash'`로 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PsychComputeSHA.m`
