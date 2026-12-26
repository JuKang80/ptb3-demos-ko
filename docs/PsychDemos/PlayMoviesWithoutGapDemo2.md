# PlayMoviesWithoutGapDemo2 — 끊김 없는 동영상 연속 재생 데모 2

- 원문: https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo2
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

호출 구문은 `PlayMoviesWithoutGapDemo2(moviename)`이에요. `moviename`에는 `*.mpg` 같은 패턴을 줄 수 있고, 그러면 현재 작업 디렉터리에서 패턴과 맞는 동영상을 모두 재생해요. ESC를 누르면 데모가 끝나요.

동영상은 차례로 재생돼요. 비동기 불러오기로 동영상 i의 끝과 i+1의 시작 사이에서 지각되는 간격을 최소화하려 해요. 동영상 i를 재생하는 동안 다음 동영상 i+1을 배경에서 불러오라고 Psychtoolbox에 요청해 i+1의 시작 시간을 최소화해요.

이 방식은 많은 동영상 파일의 연속적인 끊김 없는 재생에 `movie` 객체 하나만 써요. 장점은 사용이 단순하고 동영상 사이에 유의미한 지연 없이 연달아 재생되는 최대 품질이며, 단점은 유연성 손실이에요. 모든 동영상의 이미지 크기, 색 깊이와 형식, 종횡비, 재생 프레임률이 정확히 같아야만 동작해요. 파일 이름, 내용, 길이만 다를 수 있어요. 그 밖의 차이는 오동작을 일으키고, Matlab이나 Octave의 심각한 충돌까지 일으킬 수 있어요.

형식이 다른 동영상을 다룰 수 있는 더 유연한 방식이 필요하면 PlayMoviesWithoutGapDemo1의 방식을 쓰라고 안내해요. 그 방식은 임의의 동영상을 다룰 수 있지만 동영상 사이에 작은 간격이 생길 가능성이 더 높아요. 이력은 14.03.2012에 mk가 PlayMoviesWithoutGapDemo1에서 파생해 작성했다고 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo2.m`이에요.

[역주] 원문의 likelyhood는 likelihood의 오타로 보여요.
