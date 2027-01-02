# PlayDualMoviesDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PlayDualMoviesDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PlayDualMoviesDemo — 동영상 두 개 병렬 재생 데모](../../docs/PsychDemos/PlayDualMoviesDemo.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

```matlab
PlayDualMoviesDemo(moviename)
```

이 데모는 유효한 동영상 파일 이름 패턴(예: `moviename='*.mpg'`)을 입력받아, 현재 작업 디렉터리에서 해당 패턴과 일치하는 모든 동영상을 재생합니다. 예를 들어 `'*.mpg'` 패턴은 현재 디렉터리의 모든 MPEG 파일을 재생합니다.

이 데모는 비디오와 사운드의 동기화된 재생을 위해 자동 비동기 재생(automatic asynchronous playback)을 사용합니다. 각 동영상은 끝까지 재생된 뒤 되감기되어 처음부터 다시 재생됩니다. 위/아래 화살표 키(Cursor-Up/Down)를 누르면 동영상을 일시 정지/재개하고 재생 속도를 높이거나 낮춥니다.

왼쪽/오른쪽 화살표 키는 1초 단위로 이동합니다. `SPACE`는 목록의 다음 동영상으로 건너뜁니다. `ESC`는 데모를 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/PlayDualMoviesDemo.m`
