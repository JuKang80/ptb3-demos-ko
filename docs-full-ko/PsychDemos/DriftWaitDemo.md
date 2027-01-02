# DriftWaitDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftWaitDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftWaitDemo — waitframes로 프레임 갱신 간격 제어 데모](../../docs/PsychDemos/DriftWaitDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DriftWaitDemo([movieDurationSecs=10][, waitframes=1])
```

새로운 `Screen('DrawTexture')` 명령을 사용해 애니메이션 격자(animated grating)를 표시합니다. Psychtoolbox-3에서는 `Screen('DrawTexture')`가 기존의 `Screen('CopyWindow')`를 대체합니다.

이 데모는 구 `Screen('WaitBlanking', ...)` 동작을 에뮬레이션하는 방법을 보여 줍니다. `waitframes > 1`로 설정하면 모니터 주사 간격(monitor refresh interval)이 `waitframes`번 지날 때마다 화면을 갱신합니다.

### 선택 매개변수 (Optional parameters)

- `movieDurationSecs`: 요청하는 전체 동영상 재생 시간(초)입니다. (기본값: `10`)
- `waitframes`: 각 프레임을 그리기 전에 대기할 모니터 주사 간격(monitor refresh intervals) 횟수입니다. (기본값: `1`)

### `CopyWindow`와 `DrawTexture` 비교 (`CopyWindow` vs. `DrawTexture`)

OS 9용 Psychtoolbox에서는 시간이 중요한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임을 표시할 때 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 쓰는 함수가 아니라 MATLAB 행렬(matrix)을 표시하는 용도로만 사용해야 합니다. 선(lines), 사각형(rectangles), 타원(ovals)과 같은 다른 모든 그래픽 요소는 애니메이션 시작 전에 오프스크린 창(offscreen window)에 미리 렌더링하기보다 애니메이션 도중 화면 창(display window)에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`, `DriftDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftWaitDemo.m`
