# SimpleMovieDemo — 가장 단순한 동영상 재생 데모

- 원문: https://psychtoolbox.org/docs/SimpleMovieDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

동영상을 재생하는 가장 단순한 데모예요. 호출 구문은 `SimpleMovieDemo(moviename [, windowrect=[]])`예요.

이 최소 구성 데모는 파일 시스템 전체 경로를 포함해 이름을 제공해야 하는 동영상 하나를 정확히 한 번 재생한 뒤 종료해요. 가장 최소한의 방식이며, 더 복잡한 데모로는 PlayMoviesDemo를 보라고 안내해요. 나머지 데모들은 올바른 타이밍 같은 더 고급 개념을 보여 줘요. `moviename`을 생략하면 표준 DualDiscs.mov 동영상을 재생해요.

파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/SimpleMovieDemo.m`이에요.

[역주] `windowrect` 인자의 의미와 기본값 `[]`의 동작은 원문에 설명이 없어 미확인이에요.
