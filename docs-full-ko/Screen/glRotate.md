# Screen('glRotate') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-glRotate
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('glRotate') — 지정 축을 중심으로 OpenGL 회전 변환](../../docs/Screen/glRotate.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('glRotate', windowPtr, angle, [rx = 0], [ry = 0] ,[rz = 1]);
```

상위 기준 좌표계(enclosing reference frame)를 기준으로 공간상의 벡터 `(rx, ry, rz)`가 정의하는 축 둘레로 `'angle'`도(degrees)만큼 회전하는 변환을 정의합니다. 자세한 내용은 [OpenGL Red Book 1.0](http://www.opengl.org/documentation/red_book_1.0/) Chapter 4를 참고하세요.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
