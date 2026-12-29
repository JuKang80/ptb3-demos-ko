# Screen('Rect') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Rect
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Rect') — 창·텍스처·화면의 로컬 영역 크기 조회](../../docs/Screen/Rect.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
rect=Screen('Rect', windowPointerOrScreenNumber [, realFBSize=0]);
```

창, 텍스처 또는 화면의 로컬 사각형 영역(local rect)을 가져옵니다. 이 사각형은 왼쪽 상단 모서리가 항상 `(0,0)`이며 창 또는 화면의 실제 사용 가능한 크기(useable size)를 나타냅니다. 예를 들어 특정 스테레오 디스플레이 모드나 기타 특수 출력 모드에서는 자극을 그리는 데 실제로 사용할 수 있는 창 영역이 창이 차지하는 실제 영역보다 훨씬 작을 수 있습니다. 예: 인터리브드(interleaved) 스테레오 모드에서 창의 유효 사용 가능 높이는 실제 창 높이의 절반에 불과합니다. 창이나 화면에서 실제로 사용 가능한 그리기 영역을 얻으려면 이 함수를 사용하십시오.

선택적 `'realFBSize'` 플래그를 `1`로 설정하면 창 프레임버퍼의 실제 크기를 반환합니다. 이 옵션은 주로 Psychtoolbox 내부 용도이며 일반 사용자 코드용이 아닙니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
