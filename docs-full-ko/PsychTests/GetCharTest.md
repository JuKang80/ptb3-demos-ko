# GetCharTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetCharTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetCharTest — GetChar 문자 입력 기능 테스트](../../docs/PsychTests/GetCharTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
GetCharTest([startAt])
```

Psychtoolbox 함수 `"GetChar"`를 테스트합니다.

`GetCharTest`가 하위 테스트(subtests)로 나뉘어 있는 OS X 같은 플랫폼에서는 `"startAt"`가 허용 범위 내에 있으면 해당 하위 테스트부터 시작합니다. 그렇지 않으면 인자를 무시하고 첫 번째 하위 테스트부터 시작합니다.

`GetCharTest`는 `GetChar`에서 발생하기 쉬운 실패 모드들을 테스트합니다. 또한 `CharAvail`, `ListenChar`, `FlushEvents` 같은 문자 이벤트 관련 함수들도 함께 테스트합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/GetCharTest.m`
