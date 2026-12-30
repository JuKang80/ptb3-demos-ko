# Screen('glPushMatrix') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-glPushMatrix
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('glPushMatrix') — 현재 OpenGL 행렬을 스택에 백업](../../docs/Screen/glPushMatrix.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('glPushMatrix', windowPtr);
```

나중에 재사용할 수 있도록 현재 활성화된 OpenGL 행렬의 백업 복사본을 행렬 스택(matrix stack)에 저장합니다. 행렬 백업 스택의 용량은 제한되어 있으며, 일반적으로 27개 슬롯을 넘지 않습니다. 스택 오버플로를 방지하려면 `glPushMatrix`를 호출할 때마다 적절한 위치에서 `glPopMatrix`를 호출해야 합니다. 자세한 내용은 [OpenGL Red Book 1.0](http://www.opengl.org/documentation/red_book_1.0/) Chapter 4를 참고하세요.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
