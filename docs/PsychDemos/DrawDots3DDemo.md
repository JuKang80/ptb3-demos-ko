# DrawDots3DDemo — 빠른 3D 점 그리기 데모

- 원문: https://psychtoolbox.org/docs/DrawDots3DDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `DrawDots3DDemo([stereoMode=0][, multiSample=0]);`

OpenGL 3D 모드에서 `moglDrawDots3D()` 함수로 3D 점을 그리는 방법을 보여 줘요. 이 함수는 일반 2D 모드에서 2D 점을 그리는 `Screen('DrawDots')`와 대체로 같아요.

첫 번째 하위 데모는 Diederick Niehorster가 기여한 `CreateUniformDotsIn3DFrustum()` 표본 추출 절차로 균일하게 뽑은 무작위 3D 점으로 3D 장면 전체를 채워요. 두 번째는 최신 GPU의 GLSL 버텍스 셰이더로 복잡한 3D 점 필드 그리기를 빠르게 하는 방법을 보여 줘요. 음영이 들어간 천천히 회전하는 "Utah Teapot" 아래에는 OpenGL 조명을 받는 3D 점 100개의 원시적인 "반짝이는 불"이 있고 위치는 Matlab/Octave에서 CPU로 계산해요. 주전자 주둥이에서는 화려한 입자 분수가 나오는데, 입자 10000개의 궤적을 GLSL 버텍스 셰이더로 GPU에서 계산해요. GPU가 셰이더를 지원하지 않으면 이 하위 데모는 마법 같은 분수가 보이지 않아 꽤 지루할 수 있다고 원문이 밝혀요.

세 번째는 속도 대결이에요. 두 번째와 같은 분수를 최대한 빠르게 그리되, 화면 갱신을 수직 귀선(vertical retrace)에 맞추는 동기화를 꺼요. 분수를 20초씩 3번 그리는데, 처음에는 Matlab으로만 궤적을 계산하고, 다음에는 두 번째와 같은 셰이더로, 마지막에는 셰이더에 더해 OpenGL 디스플레이 리스트로 모든 데이터를 GPU의 빠른 VRAM에 저장해 추가 속도 향상을 노려요. 세 번의 벤치마크가 끝나면 데모가 종료되고 세 방법으로 얻을 수 있는 평균 다시 그리기 속도를 출력해요. 최신 시스템과 최신 그래픽 카드에서는 GPU+VRAM, GPU, Matlab/CPU 순으로 꽤 큰 속도 향상을 볼 수 있다고 해요. 네 번째는 관찰자에게 다가오며 커지는 입자 분수로 "워프 비행"을 시뮬레이션해요.

좋은 3D 스테레오 장비나 최소한 아나글리프 안경이 있으면 스테레오 표시 옵션도 써 보라고 권해요. 예를 들어 `stereoMode == 8`은 적청 아나글리프예요. ESCape 키를 누르면 데모가 계속돼 다음 하위 데모로 넘어가고, 마우스 클릭은 일부 데모를 일시정지시키며 다시 클릭하면 계속돼요.

선택 인자 `stereoMode`를 0이 아닌 값으로 설정하면 최소한 두 번째 데모를 `stereoMode` 플래그가 정한 방법으로 양안 스테레오 제시 모드로 렌더링해요. 사용 가능한 모드는 예를 들어 ImagingStereoDemo를 보라고 해요. `multiSample`을 0이 아닌 값으로 설정하면 멀티샘플 안티에일리어싱을 켜지만, 보통 부드럽게 처리한 3D 점에서는 좋은 결과를 주지 않는다고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/DrawDots3DDemo.m`이에요.

[역주] 원문의 "GPU's", "3 times a 20 seconds duration", "at lest", "Btw." 표기는 원문 표기로 보여요.
