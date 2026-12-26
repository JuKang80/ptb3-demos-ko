# ImagingStereoMoviePlayer — 스테레오·VR·HDR 동영상 플레이어

- 원문: https://psychtoolbox.org/docs/ImagingStereoMoviePlayer
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `ImagingStereoMoviePlayer(moviefile [, stereoMode=8][, imaging=1][, anaglyphmode=0][, screenid=max][, hdr=0][, topBottom=0])`

스테레오 동영상을 위한 최소 구성 플레이어예요. `moviefile` 파일에서 동영상을 읽고, 각 동영상 프레임의 왼쪽 절반에는 왼눈 이미지, 오른쪽 절반에는 오른눈 이미지가 들어 있어야 해요.

`stereoMode`는 제시 모드로 기본값은 모드 8(적청 아나글리프)이에요. `imaging`을 1로 설정하면 스테레오 표시에 Psychtoolbox 이미징 파이프라인을 써서 아나글리프 스테레오 게인 설정과 더 고급 아나글리프 알고리즘을 쓸 수 있어요. stereoMode 103은 VR HMD에서 스테레오 표시를 활성화해요.

`anaglyphmode`는 이미징이 켜졌을 때 아나글리프 알고리즘 종류를 고르게 해요. 0은 표준, 1은 회색, 2는 반컬러, 3은 최적화 컬러, 4는 풀컬러 아나글리프예요. 자세한 설명과 참고문헌은 SetAnaglyphStereoParameters 도움말을 보라고 해요. `screenid`는 대상 디스플레이 화면의 Screen id이고(다중 디스플레이 구성), 기본으로는 id가 가장 큰 화면을 써요.

선택 플래그 `hdr`를 0이 아닌 값으로 지정하면 데모는 온스크린 창이 HDR-10 가능 디스플레이 장치와 시스템에 표시될 것으로 보고 HDR 모드 전환을 시도해요. 운영체제와 GPU 드라이버, GPU, 디스플레이 조합이 HDR을 지원하지 않으면 오류로 중단돼요. 그렇지 않으면 동영상이 HDR-10으로 인코딩됐을 것으로 보고 그에 맞게 표시하려 해요. 플래그 1은 그 동작만 해요. 플래그 2는 동영상의 가정 EOTF를 PQ 유형으로 수동 강제해요. 즉 동영상이 전형적인 Perceptual Quantizer 인코딩의 HDR-10 동영상이라고 가정해요. GStreamer 버전이 1.18.0보다 오래돼 HDR을 완전히 지원하지 못하는 시스템에서 HDR 콘텐츠를 재생할 때 유용하고, 이 해킹으로 겨우 버틸 수 있게 해 줄 수 있어요. 반환되는 HDR 메타데이터가 없는 것도 제한이라, HDR 디스플레이가 그것을 기대하면 최상의 품질을 얻지 못해요. HDR 재생에는 GStreamer 1.18 이상으로 업그레이드하라고 권해요.

stereoMode 4나 5는 Linux/X11에서만 가능한 이중 디스플레이 HDR 재생용 대안 HDR 표시 방식을 써요. 현재 다른 운영체제에서는 지원되지 않아 단일 디스플레이 스테레오로만 HDR 재생이 돼요.

`topBottom` 선택 플래그를 1로 설정하면 동영상의 상하 인코딩을 가정해 그에 맞게 처리하고, 그렇지 않으면 좌우 인코딩을 가정해요.

왼쪽 이미지는 화면 중앙에 있고, 오른쪽 이미지 위치는 마우스 커서를 움직여 눈 사이 거리에 맞게 옮길 수 있어요. 아무 키나 누르면 플레이어가 종료돼요.

파일 위치는 `Psychtoolbox/PsychDemos/ImagingStereoMoviePlayer.m`이에요.

[역주] 원문의 "accordignly" 오타와 "[GStreamer](GStreamer)" 링크 표기, "right images position" 표기는 원문 표기로 보여요.
