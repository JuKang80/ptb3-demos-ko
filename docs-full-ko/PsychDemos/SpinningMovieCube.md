# SpinningMovieCube — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SpinningMovieCube
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SpinningMovieCube — 동영상 텍스처 3D 큐브 데모](../../docs/PsychDemos/SpinningMovieCube.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

`SpinningMovieCubeDemo` — MATLAB-OpenGL 툴박스 사용 시연

이 데모는 MATLAB 스크립트에서 OpenGL 명령을 PTB의 동영상 재생 기능과 함께 사용하는 방법을 시연합니다. 무작위로 회전하는 3차원 텍스처 정육면체(cube)를 표시합니다. 정육면체의 여섯 면에는 QuickTime 동영상 파일에서 불러와 재생하는 QuickTime 비디오가 표시됩니다.

언제든 아무 키나 누르면 데모를 중지합니다.

### 주목할 만한 구현 세부 사항 (Notable implementation details):

구현 방식은 `SpinningCubeDemo`와 거의 동일하므로 먼저 그 파일을 이해하시기 바랍니다.

이 데모는 `Screen('GetOpenGLTexture')` 함수를 사용하여 동영상에서 불러온 Psychtoolbox `Texture`를 OpenGL에서 3D 텍스처 매핑에 사용할 수 있게 만듭니다.

동영상 파일을 연 뒤 루프 안에서 비디오 이미지를 프레임 단위로 가져옵니다. Psychtoolbox 텍스처로 저장된 이미지들은 회전하는 정육면체의 각 면에 그릴 수 있도록 표준 OpenGL 텍스처로 제공됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SpinningMovieCube.m`
