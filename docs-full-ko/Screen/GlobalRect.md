# Screen('GlobalRect') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GlobalRect
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GlobalRect') — 데스크톱 기준 전역 영역 좌표 조회](../../docs/Screen/GlobalRect.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
rect=Screen('GlobalRect', windowPointerOrScreenNumber);
```

창, 텍스처, 또는 화면의 전역 사각형 영역(`global rect`)을 가져옵니다. 이는 데스크톱 좌표계의 원점 `(0, 0)`을 기준으로 화면이나 온스크린 창이 실제로 차지하는 위치 및 사각형 영역입니다. 보조 디스플레이 화면은 미러(mirror) 모드의 켜짐·꺼짐 여부와 디스플레이 설정 대화상자에서 디스플레이가 어떻게 배치되어 있는지에 따라 왼쪽 위 모서리가 `(0, 0)`이 아니라 적절한 오프셋 위치에 놓입니다. 전체 화면 모드로 표시되지 않는 온스크린 창은 왼쪽 위와 오른쪽 아래 모서리 좌표가 적절하게 설정됩니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
