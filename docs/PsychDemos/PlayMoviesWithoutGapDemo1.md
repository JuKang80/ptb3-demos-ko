# PlayMoviesWithoutGapDemo1 — 끊김 없는 동영상 연속 재생 데모 1

- 원문: https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo1
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

호출 구문은 `PlayMoviesWithoutGapDemo1(moviename)`이에요. `moviename`에는 `*.mpg` 같은 패턴을 줄 수 있고, 그러면 현재 작업 디렉터리에서 패턴과 맞는 동영상을 모두 재생해요. ESC를 누르면 데모가 끝나요.

동영상은 차례로 재생돼요. 비동기 불러오기로 동영상 i의 끝과 i+1의 시작 사이에서 지각되는 간격을 최소화하려 해요. 동영상 i를 재생하는 동안 다음 동영상 i+1을 배경에서 불러오라고 Psychtoolbox에 요청해 i+1의 시작 시간을 최소화해요.

모든 동영상이 그 데모에 적힌 제약을 만족할 때 쓸 수 있는 더 효율적이고 더 끊김 없는 해법으로 PlayMoviesWithoutGapDemo2도 보라고 안내해요.

파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo1.m`이에요.
