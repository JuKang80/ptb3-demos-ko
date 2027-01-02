# PsychPortAudio('Verbosity') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-Verbosity
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('Verbosity') — 메시지 출력 수준 설정·조회](../../docs/PsychSound/PsychPortAudio-Verbosity.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
oldlevel = PsychPortAudio('Verbosity' [,level]);
```

오류/경고/상태 메시지의 상세 출력 수준(verbosity)을 설정합니다. `'level'`은 선택적 새 출력 수준이며, `'oldlevel'`은 기존 출력 수준입니다. 다음 수준들이 지원됩니다:

- `0`: 모든 출력 끄기 (Shut up)
- `1`: 오류만 출력
- `2`: 경고도 함께 출력
- `3`: 일부 정보도 함께 출력
- `4`: 더 유용한 정보 출력 (기본값)
- `>5`: 매우 상세하게 출력 (주로 드라이버 자체의 디버깅 용도)

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
