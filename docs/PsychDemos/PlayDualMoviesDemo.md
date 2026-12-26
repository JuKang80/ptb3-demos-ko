# PlayDualMoviesDemo — 동영상 두 개 병렬 재생 데모

- 원문: https://psychtoolbox.org/docs/PlayDualMoviesDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

호출 구문은 `PlayDualMoviesDemo(moviename)`이에요. MovieDemos 폴더 목록에서는 PlayMoviesDemo와 같지만 동영상 두 개를 병렬로 재생한다고 소개해요.

`moviename`에는 `*.mpg` 같은 패턴을 줄 수 있고, 그러면 현재 작업 디렉터리에서 패턴과 맞는 동영상을 모두 재생해요. 자동 비동기 재생으로 영상과 소리를 동기화해 재생해요. 각 동영상은 끝까지 재생된 뒤 되감겨 처음부터 다시 재생돼요. 위·아래 방향키는 일시 정지·재개와 재생 속도 증감을 해요. 좌·우 방향키는 1초 단위로 이동하고, SPACE는 목록의 다음 동영상으로, ESC는 데모 종료예요.

파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayDualMoviesDemo.m`이에요.

[역주] 원문의 `left- right` 표기는 원문 표기예요. 단독 페이지 본문에는 동영상 두 개를 병렬로 재생한다는 설명이 직접 없어, 그 소개는 MovieDemos 폴더 목록 기준이에요.
