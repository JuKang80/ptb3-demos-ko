# TextureSharingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TextureSharingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TextureSharingTest — OpenGL 컨텍스트 간 Texture 공유 테스트](../../docs/PsychTests/TextureSharingTest.md)

---

##### > Psychtoolbox > PsychTests

`TextureSharingTest` – OpenGL 컨텍스트 리소스 공유를 테스트합니다.

하나의 온스크린 창에 Texture를 생성하고 두 번째 창을 연 뒤, 두 창 모두에 해당 Texture를 그립니다. 정상적으로 동작해야 하며, 그렇지 않으면 GPU 드라이버 버그입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/TextureSharingTest.m`
