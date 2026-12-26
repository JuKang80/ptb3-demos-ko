# MovieDemos — 동영상 재생 데모 폴더

- 원문: https://psychtoolbox.org/docs/MovieDemos
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

GStreamer 동영상 재생 함수 사용을 보여 주는 데모 폴더예요. 정보는 대응하는 Screen 하위 함수의 도움말을 읽으라고 안내해요.

목록은 이래요. SimpleMovieDemo는 동영상을 재생하는 가장 단순한 데모예요. PlayMoviesDemo는 소리가 있는 동영상 하나를 한 번에 재생하는 단순한 재생을 보여 줘요. PlayDualMoviesDemo는 PlayMoviesDemo와 같지만 동영상 두 개를 병렬로 재생해요. PlayInterlacedMovieDemo는 GLSL 실시간 비디오 디인터레이서 사용의 단순한 데모예요. PlayMoviesWithoutGapDemo1은 동영상 하나를 재생하면서 다른 하나를 열어 끊김 없는 재생을 해요. PlayMoviesWithoutGapDemo2는 GStreamer 전용으로, 끊김 없는 재생의 최적화 버전이에요. DetectionRTInVideoDemo는 제시된 동영상 파일에서 어떤 사건의 탐지에 대한 반응 시간을 수집하는 방법을 보여 주며 타이밍을 맞추는 일을 처리해요. LoadMovieIntoTexturesDemo는 임의의 속도와 순서로 빠르게 재생할 수 있도록 동영상을 텍스처 스택에 빠르게 불러와요.

파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/Contents.m`이에요.

[역주] 원문의 infos 표기와 PlayMoviesWithoutGapDemo2 설명 뒤에 이어지는 movie in the background to reduce gaps between movies 조각은 문장이 끊긴 원문 표기로 보여요. 개별 데모의 단독 페이지 존재는 미확인이에요.
