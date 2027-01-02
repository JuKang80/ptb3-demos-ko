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

새로운 `Screen('DrawTexture')` 명령을 사용하여 애니메이션 격자(animated grating)를 표시합니다. Psychtoolbox-3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대체합니다.

이 데모는 구 `Screen('WaitBlanking', ...)` 동작을 에뮬레이션하는 방법을 설명합니다. `waitframes > 1`로 설정하면 화면이 매 `waitframes`번째 모니터 주사 간격(monitor refresh interval)마다 한 번씩만 갱신됩니다.

### 선택 매개변수 (Optional parameters)

- `movieDurationSecs`: 요청하는 동영상의 전체 재생 시간(초 단위)입니다.
- `waitframes`: 각 프레임을 그리기 전에 대기할 모니터 주사 간격 횟수입니다.

### `CopyWindow` 대 `DrawTexture` (`CopyWindow` vs. `DrawTexture`)

OS 9 Psychtoolbox에서는 시간에 민감한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임 표시에 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 사용해서는 안 되며, MATLAB 행렬을 표시할 때만 사용해야 합니다. 선, 사각형, 타원과 같은 다른 모든 그래픽 요소는 애니메이션 전에 오프스크린 윈도우에 미리 렌더링하기보다는, 애니메이션 중에 디스플레이 윈도우에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`, `DriftDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftWaitDemo.m`
