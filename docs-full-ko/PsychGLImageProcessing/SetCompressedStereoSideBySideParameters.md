# SetCompressedStereoSideBySideParameters — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetCompressedStereoSideBySideParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetCompressedStereoSideBySideParameters — HDMI 압축 Side-by-Side 스테레오 배치 조정](../../docs/PsychGLImageProcessing/SetCompressedStereoSideBySideParameters.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
SetCompressedStereoSideBySideParameters(win, [0, 0], [0.5, 1], [0.5, 0], [0.5, 1]);
```

좌안 및 우안 프레임을 수평으로 늘려 전체 해상도 창을 채우는 디스플레이에서 이미징 모드가 동작하도록 상하(over-under) 스테레오 매개변수를 좌우 나란히(side-by-side) 스테레오 매개변수로 변경합니다.

창 설정 중에 다음을 호출한 경우, 이 루틴은 온스크린 창 생성 시 기본 매개변수로 `PsychImaging()`에 의해 자동 호출됩니다:

```matlab
PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo');
```

좌우 나란히 스테레오 제시에서 기본값이 아닌 합성(composition) 매개변수를 사용하려면 `PsychImaging('OpenWindow', ...);` 이후에 이 함수를 직접 호출할 수 있습니다.

### 압축 Side-by-Side 스테레오의 동작 방식 (This is how compressed side-by-side stereo works)

1. 사용자 코드는 전체 디스플레이 해상도로 좌안 및 우안 프레임버퍼에 자극을 그립니다.
2. `Screen('Flip')`이 이 자극들을 수평으로 압축하여 출력 프레임버퍼에 배치합니다.
3. 표시 시점에 디스플레이가 절반 너비의 프레임들을 전체 너비로 늘립니다:

```text
_________        _________       _________
| L | R |   ---> | <-L->  |  +   | <-R->  |
---------        ----------      ----------
```

좌우 나란히 압축(Side-by-side compressed) 이미지는 널리 쓰이는 여러 스테레오 HDMI 형식 중 하나입니다.

이 기능이 동작하려면 스테레오 모드가 `2` 또는 `3`으로 설정되어 있거나, 위에서 언급한 `PsychImaging()` 함수가 설정 단계에서 호출되어 있어야 합니다.

### 예시 함수 호출 (Example function call)

```matlab
SetCompressedStereoSideBySideParameters(win, [0, 0], [0.5, 1], [0.5, 0], [0.5, 1])
```

상하(Top/Bottom) 스테레오 모드의 온스크린 창에서 `win = PsychImaging('OpenWindow', ...);` 호출 이후에 이 함수를 호출하면 스테레오 뷰 그리기 매개변수를 변경할 수 있습니다.

온스크린 창 핸들 `win`을 제외한 모든 매개변수는 선택적이며 합리적인 내장 기본값을 가집니다:

- `leftOffset`: 상대 좌표 기준 좌안 프레임버퍼의 좌측 상단 `[x, y]` 오프셋입니다. `[0, 0]`은 프레임버퍼의 좌측 상단, `[1, 0]`은 오른쪽으로 디스플레이 창 너비 1배 위치, `[2, 0]`은 오른쪽으로 디스플레이 창 너비 2배 위치 등을 의미합니다.
- `leftScale`: 좌안 이미지 버퍼의 배율(scaling)입니다. 예를 들어 `[1, 1]`은 크기 변경 없음, `[0.75, 0.5]`는 원래 너비의 75%, 원래 높이의 50%로 축소함을 뜻합니다.
- `rightOffset`, `rightScale`: 우안 이미지에 대해 동일하게 적용됩니다.

이 함수는 David Hoffman의 영감과 공동 구현으로 만들어졌습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/SetCompressedStereoSideBySideParameters.m`
