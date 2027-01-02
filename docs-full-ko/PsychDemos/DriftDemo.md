# DriftDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DriftDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DriftDemo — Screen('DrawTexture') 기본 애니메이션 격자 데모](../../docs/PsychDemos/DriftDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DriftDemo
```

새로운 `Screen('DrawTexture')` 명령을 사용하여 애니메이션 격자(animated grating)를 표시합니다. Psychtoolbox-3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대체합니다.

이 데모는 프레임 애니메이션을 수행하는 방법을 보여 주는 매우 단순하고 최소화된 기본 예제입니다. 격자(grating)와 가보(Gabor)를 훨씬 더 효율적으로 그리는 방법은 `DriftDemo2`, `DriftDemo3`, `DriftDemo4`, `ProceduralGaborDemo`, `GarboriumDemo`, `ProceduralGarboriumDemo`, `DriftWaitDemo`를 참고하십시오.

### `CopyWindow` 대 `DrawTexture` (`CopyWindow` vs. `DrawTexture`)

OS 9 Psychtoolbox에서는 시간에 민감한 모든 이미지 표시, 특히 애니메이션 자극의 동영상 프레임 표시에 `Screen('CopyWindow')`를 사용했습니다. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소를 표시하는 데 사용해서는 안 되며, MATLAB 행렬(matrices)을 표시할 때만 사용해야 합니다. 선(lines), 사각형(rectangles), 타원(ovals)과 같은 다른 모든 그래픽 요소는 애니메이션 전에 오프스크린 윈도우(offscreen windows)에 미리 렌더링하기보다는, 애니메이션 중에 디스플레이 윈도우에 직접 그리는 것을 권장합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DriftDemo.m`
