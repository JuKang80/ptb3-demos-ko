# TextToStuffColorMismatchTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TextToStuffColorMismatchTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TextToStuffColorMismatchTest — 텍스트 색상 일치 테스트](../../docs/PsychTests/TextToStuffColorMismatchTest.md)

---

##### > Psychtoolbox > PsychTests

`TextToStuffColorMismatchTest` - 텍스트가 요청된 색상 그대로 그려지는지 테스트합니다.

과거에는 오래전 릴리스된 PTB 버전에서 사용되던 OS X CoreText 렌더러의 버그를 시연하는 용도였습니다. 오늘날에는 Apple의 문제 많은 렌더러 대신 PTB 자체의 OS 독립적 플러그인 텍스트 렌더러를 기본으로 사용하므로, 이제는 이를 테스트합니다.

### 변경 이력

- `16-Jun-2015 mk`: 사용자 `shandelman116`이 제공한 코드에서 파생.
- `14-Jul-2015 mk`: OS X에서 렌더러 `0 == CoreText`가 된 새 상황에 맞춰 조정.
- `14-Nov-2021 mk`: 2021년 기준으로 불필요한 코드 다수 제거.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/TextToStuffColorMismatchTest.m`
