# ptb3-demos-ko

**Psychtoolbox-3(PTB-3)** 공식 `PsychDemos`의 실행 코드는 한 글자도 바꾸지 않고 그대로 유지하면서, **영어 주석만 읽기 쉬운 한국어로 번역**해 모아 두는 저장소입니다.

## 원칙
- **폴더 구조 동일**: 공식 Psychtoolbox 배포판과 같은 `PsychDemos/` 경로 구조를 그대로 따릅니다.
- **실행 코드 100% 무변경**: 주석과 빈 줄을 제외하면 원본 공식 데모 파일과 코드가 완전히 동일합니다.
- **라이선스 준수**: 원본 Psychtoolbox-3의 [License.txt](License.txt)와 각 파일의 저작권·변경 이력 표기를 그대로 유지합니다. (`PsychContributed/` 등 비상업 전용 하위 폴더는 제외하고 오픈소스 `PsychDemos/`만 다룹니다.)
- **투명한 출처 표기 · 검증 한계 공개**: 외부 참고 저장소·튜토리얼의 라이선스와 비복제 경계, 그리고 공식 HTTP 404 요약 문서 현황은 [**`ATTRIBUTION.md`**](ATTRIBUTION.md)에 모두 정리해 두었습니다.

## 면책 조항 (Disclaimer)
- **비영리 학술 목적**: 본 프로젝트는 국내 뇌과학·심리학 연구자 및 학생들의 학습과 실험 구현을 돕기 위한 비영리 오픈소스 프로젝트입니다.
- **무보증(AS-IS) 안내**: 주석 번역 과정에서 발생할 수 있는 오역이나 실험 환경·타이밍 이슈에 대해 원작자 및 번역자는 책임을 지지 않으며, 실제 연구·실험 적용 시에는 반드시 원본 공식 코드 및 문서와 교차 검증해야 합니다.

## 번역 완료 목록 (`PsychDemos/`)

| 파일 | 핵심 주제 | 한 줄 설명 |
|---|---|---|
| [`PsychDemos/GratingDemo.m`](PsychDemos/GratingDemo.m) | 정지 사인파 격자 | `meshgrid` + `sin` + 가우시안 마스크로 정지 격자 1장을 그리는 가장 단순한 데모 |
| [`PsychDemos/DriftDemo2.m`](PsychDemos/DriftDemo2.m) | 움직이는 격자 · `DrawTexture` 회전 | 1D 텍스처 + `Screen('DrawTexture', ..., angle)` 회전 + 알파 블렌딩 가우시안 마스크 데모 |
| [`PsychDemos/ECVP2013/HelloWorldDemo.m`](PsychDemos/ECVP2013/HelloWorldDemo.m) | 최소 창 열기 · 텍스트 출력 | `PsychDefaultSetup(2)` + `PsychImaging` 창 생성 + `DrawFormattedText` + `Flip` 최소 입문 데모 |
| [`PsychDemos/ECVP2013/HelloAlphaDemo.m`](PsychDemos/ECVP2013/HelloAlphaDemo.m) | Alpha 블렌딩 기초 | `Screen('BlendFunction')`으로 RGBA 투명도가 적용된 사각형 3개를 겹쳐 그리는 최소 데모 |
| [`PsychDemos/ECVP2013/HelloSpiralTextureDemo.m`](PsychDemos/ECVP2013/HelloSpiralTextureDemo.m) | 나선 Texture · 색상 변조 | `meshgrid` + `cart2pol`로 만든 나선 `Texture` 4개를 `DrawTextures`와 `colorMod`로 한 번에 그리는 데모 |
| [`PsychDemos/ECVP2013/HelloAnimationDemo.m`](PsychDemos/ECVP2013/HelloAnimationDemo.m) | 사인파 왕복 애니메이션 | `GetFlipInterval`과 `Priority`를 사용해 빨간 사각형이 화면 좌우로 부드럽게 진동하는 애니메이션 데모 |
| [`PsychDemos/ECVP2013/HelloShapesDemo.m`](PsychDemos/ECVP2013/HelloShapesDemo.m) | 기본 도형 그리기 | 사각형·타원·선·다각형의 채우기 및 테두리 두께·색상을 그리는 입문 데모 |
| [`PsychDemos/ECVP2013/HelloGaborArrayDemo.m`](PsychDemos/ECVP2013/HelloGaborArrayDemo.m) | 절차적 Gabor 배열 · 고리 배치 | `CreateProceduralGabor`로 고리형 Gabor 배열을 만들고 각기 다른 위상 속도로 움직이는 데모 |
| [`PsychDemos/AlphaImageDemo/AlphaImageDemo.m`](PsychDemos/AlphaImageDemo/AlphaImageDemo.m) | 가우시안 Alpha 마스크 | 마우스 커서 위치를 따라가며 가우시안 투명도 마스크로 이미지를 가려 보여주는 데모 |
| [`PsychDemos/PsychTutorials/ImagingVideoCaptureDemo.m`](PsychDemos/PsychTutorials/ImagingVideoCaptureDemo.m) | 실시간 비디오 캡처 · Texture | `Screen('OpenVideoCapture')`로 웹캠 영상을 실시간 캡처해 `Flip` 루프에 표시하는 데모 |
| [`PsychDemos/PsychTutorials/AlphaImageTutorial.m`](PsychDemos/PsychTutorials/AlphaImageTutorial.m) | Alpha 블렌딩 튜토리얼 | 투명도 마스크·배경·전경 이미지를 `BlendFunction`으로 합성하는 단계별 튜토리얼 |
| [`PsychDemos/PsychTutorials/PlayDualMoviesTutorial.m`](PsychDemos/PsychTutorials/PlayDualMoviesTutorial.m) | 다중 동영상 재생 | 두 개의 동영상 파일을 동시에 열어 프레임 단위로 동기화 재생하는 튜토리얼 |
| [`PsychDemos/PsychTutorials/DriftingMaskedGratingTutorial.m`](PsychDemos/PsychTutorials/DriftingMaskedGratingTutorial.m) | 이동 격자 · 마스크 튜토리얼 | 1D/2D 격자와 마스크 `Texture` 조합으로 이동하는 격자 자극을 구현하는 튜토리얼 |
| [`PsychDemos/PsychTutorials/GazeContingentTutorial.m`](PsychDemos/PsychTutorials/GazeContingentTutorial.m) | 시선 연동(Gaze-Contingent) 자극 | 마우스(시선 대용) 위치에 따라 원형 중심와 영역과 주변부 흐림 이미지를 실시간 합성하는 튜토리얼 |
| [`PsychDemos/PsychExampleExperiments/OldNewRecognition/OldNewRecogExp.m`](PsychDemos/PsychExampleExperiments/OldNewRecognition/OldNewRecogExp.m) | 신구 재인 기억 실험 | 학습(Study)과 검사(Test) 단계로 구성된 전체 인지심리학 재인 실험과 결과 파일 저장 예제 |
| [`PsychDemos/PsychExampleExperiments/MullerLyerIllusion.m`](PsychDemos/PsychExampleExperiments/MullerLyerIllusion.m) | 뮐러-라이어 착시 측정 | 양끝 화살촉 방향에 따른 선분 길이 지각 착시를 조절법으로 측정·플롯하는 실험 예제 |
| [`PsychDemos/DrawSomeTextDemo.m`](PsychDemos/DrawSomeTextDemo.m) | 기본 텍스트 출력 | `Screen('DrawText')`와 `DrawFormattedText`로 화면에 다양한 글꼴·색상 텍스트를 그리는 기본 데모 |
| [`PsychDemos/FontDemo.m`](PsychDemos/FontDemo.m) | 글꼴 목록 · 스타일 설정 | 설치된 글꼴을 확인하고 텍스트 크기·스타일·글꼴을 바꿔 출력하는 데모 |
| [`PsychDemos/MouseTraceDemo2.m`](PsychDemos/MouseTraceDemo2.m) | 마우스 궤적 그리기 v2 | `GetMouse`로 마우스 좌표를 추적하며 `Screen('DrawLines')`로 부드럽게 선을 그리는 데모 |
| [`PsychDemos/MouseTraceDemo.m`](PsychDemos/MouseTraceDemo.m) | 마우스 궤적 그리기 v1 | 마우스를 드래그해 오프스크린 창(`OpenOffscreenWindow`)에 선을 그리는 기본 데모 |
| [`PsychDemos/MouseMotionRecordingDemo.m`](PsychDemos/MouseMotionRecordingDemo.m) | 마우스 이동 궤적 기록 | 마우스 이동 좌표를 시간과 함께 배열에 기록하고 플롯하는 데모 |
| [`PsychDemos/LineStippleDemo.m`](PsychDemos/LineStippleDemo.m) | 점선(Line Stipple) 패턴 | `Screen('LineStipple')`로 다양한 점선·파선 패턴을 그리는 데모 |
| [`PsychDemos/MovingLineDemo.m`](PsychDemos/MovingLineDemo.m) | 이동하는 선 · 수직 동기 | 화면을 가로질러 이동하는 선을 `Flip` 주기에 맞춰 그리는 기본 애니메이션 데모 |
| [`PsychDemos/BasicSoundOutputDemo.m`](PsychDemos/BasicSoundOutputDemo.m) | PsychPortAudio 사운드 출력 | `PsychPortAudio`로 저지연 삐 소리(beep)를 지정 횟수만큼 반복 재생하는 기본 오디오 데모 |
| [`PsychDemos/DriftDemo.m`](PsychDemos/DriftDemo.m) | 이동 사인파 격자 v1 | 미리 만든 격자 프레임 `Texture` 배열을 순차 `DrawTexture`로 재생해 움직이는 격자를 보여 주는 데모 |
| [`PsychDemos/FastNoiseDemo.m`](PsychDemos/FastNoiseDemo.m) | 고속 동적 노이즈 | 매 프레임 무작위 노이즈 `Texture`를 생성해 빠르게 화면에 출력하는 데모 |
| [`PsychDemos/LinesDemo.m`](PsychDemos/LinesDemo.m) | 선 그리기 · 별빛 효과 | `Screen('DrawLines')`와 안티에일리어싱으로 수많은 선과 움직이는 별빛 효과를 그리는 데모 |
| [`PsychDemos/DriftWaitDemo.m`](PsychDemos/DriftWaitDemo.m) | 이동 격자 · `WaitFrames` 타이밍 | `Flip` 주기를 조절하고 선명한 프레임 타이밍으로 격자를 이동시키는 데모 |
| [`PsychDemos/DrawFormattedTextDemo.m`](PsychDemos/DrawFormattedTextDemo.m) | 서식 텍스트 정렬·줄바꿈 | `DrawFormattedText`로 중앙·좌우 정렬, 자동 줄바꿈, 90도 회전 텍스트를 출력하는 데모 |
| [`PsychDemos/DrawFormattedText2Demo.m`](PsychDemos/DrawFormattedText2Demo.m) | 리치 서식 텍스트(`DrawFormattedText2`) | HTML 유사 태그로 글꼴·색상·정렬을 섞어 출력하는 `DrawFormattedText2` 데모 |
| [`PsychDemos/FastMaskedNoiseDemo.m`](PsychDemos/FastMaskedNoiseDemo.m) | 고속 마스크 노이즈 | 고속 노이즈 `Texture` 위에 투명도 마스크를 씌워 원형/가우시안 영역만 보여주는 데모 |
| [`PsychDemos/BasicSoundInputDemo.m`](PsychDemos/BasicSoundInputDemo.m) | PsychPortAudio 사운드 녹음 | `PsychPortAudio`로 마이크 입력을 저지연 녹음하고 WAV 파일 저장 및 재생하는 데모 |
| [`PsychDemos/GarboriumDemo.m`](PsychDemos/GarboriumDemo.m) | 대량 절차적 Gabor 무리 | 수백 개의 절차적 Gabor 패치를 한 번의 `DrawTextures` 호출로 실시간 렌더링하는 데모 |
| [`PsychDemos/KbDemo.m`](PsychDemos/KbDemo.m) | `KbCheck` · `KbWait` 키보드 입력 | `KbName('UnifyKeyNames')`로 키 이름 매핑 후 `KbWait`·`KbCheck`로 반응시간과 키 상태를 측정하는 데모 |
| [`PsychDemos/ProceduralGaborDemo.m`](PsychDemos/ProceduralGaborDemo.m) | 절차적 Gabor 패치 | `CreateProceduralGabor`로 실시간 변조 가능한 단일 Gabor 자극을 그리는 데모 |
| [`PsychDemos/DotDemo.m`](PsychDemos/DotDemo.m) | 무작위 점 운동(RDK) | `Screen('DrawDots')`로 원형 조리개 안에서 움직이는 수백 개의 점(dot)을 그리는 데모 |
| [`PsychDemos/KbQueueDemo.m`](PsychDemos/KbQueueDemo.m) | `KbQueue` 고정밀 키 입력 | `KbQueueCreate`·`KbQueueStart`로 백그라운드에서 놓침 없이 키 입력 이벤트를 수집하는 데모 |
| [`PsychDemos/PsychTutorials/ImageMixingTutorial.m`](PsychDemos/PsychTutorials/ImageMixingTutorial.m) | 실시간 이미지 합성(`ImageMixing`) | 두 이미지 `Texture`를 `BlendFunction`과 알파 가중치로 실시간 혼합·전환하는 튜토리얼 |
| [`PsychDemos/PsychExampleExperiments/MinimumMotionExp.m`](PsychDemos/PsychExampleExperiments/MinimumMotionExp.m) | 최소 운동(Minimum Motion) 실험 | 색채 대립 격자의 위상·휘도 균형을 조절해 등휘도점(isoluminance)을 찾는 실험 예제 |
| [`PsychDemos/PsychTutorials/AdditiveBlendingForLinearSuperpositionTutorial.m`](PsychDemos/PsychTutorials/AdditiveBlendingForLinearSuperpositionTutorial.m) | 가산 블렌딩 · 선형 중첩 | `GL_ONE, GL_ONE` 가산 블렌딩과 부동소수점 프레임버퍼로 다중 자극을 선형 중첩하는 튜토리얼 |
| [`PsychDemos/ECVP2013/Contents.m`](PsychDemos/ECVP2013/Contents.m) | ECVP 2013 데모 목차 | ECVP 2013 워크숍 입문 데모 폴더 안내 |
| [`PsychDemos/OpenEXRImages/Contents.m`](PsychDemos/OpenEXRImages/Contents.m) | OpenEXR HDR 이미지 안내 | OpenEXR 샘플 HDR 이미지 출처 및 라이선스 안내 |
| [`PsychDemos/GPGPUDemos/Contents.m`](PsychDemos/GPGPUDemos/Contents.m) | GPGPU 데모 목차 | GPU 병렬 연산(GPGPU) 기반 고속 영상처리 데모 폴더 안내 |
| [`PsychDemos/GPGPUDemos/GPUFFTDemo1.m`](PsychDemos/GPGPUDemos/GPUFFTDemo1.m) | GPU FFT 고속 푸리에 변환 | `PsychGPUControl`과 GLSL 셰이더로 실시간 2D FFT 필터링을 수행하는 데모 |
| [`PsychDemos/GPGPUDemos/GPUFFTMoviePlaybackDemo.m`](PsychDemos/GPGPUDemos/GPUFFTMoviePlaybackDemo.m) | GPU FFT 실시간 동영상 필터링 | 재생 중인 동영상 프레임에 실시간 2D GPU FFT 필터링을 적용하는 데모 |
| [`PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m`](PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m) | GPU FFT 실시간 웹캠 필터링 | 실시간 비디오 캡처 영상에 GPU 기반 2D FFT 필터링을 적용하는 데모 |
| [`PsychDemos/MovieDemos/Contents.m`](PsychDemos/MovieDemos/Contents.m) | 동영상 데모 목차 | GStreamer 기반 동영상 재생 데모 폴더(`MovieDemos/`) 안내 |
| [`PsychDemos/MovieDemos/SimpleMovieDemo.m`](PsychDemos/MovieDemos/SimpleMovieDemo.m) | 최소 동영상 재생 | `Screen('OpenMovie')`로 동영상 1편을 열어 재생하는 가장 단순한 데모 |
| [`PsychDemos/MovieDemos/PlayInterlacedMovieDemo.m`](PsychDemos/MovieDemos/PlayInterlacedMovieDemo.m) | 인터레이스 동영상 디인터레이싱 | GLSL 셰이더로 인터레이스 영상을 실시간 디인터레이싱해 재생하는 데모 |
| [`PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo2.m`](PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo2.m) | 끊김 없는 연속 동영상 재생 | 여러 동영상을 백그라운드에서 미리 열어 틈 없이(gapless) 연속 재생하는 데모 |
| [`PsychDemos/MovieDemos/PlayDualMoviesDemo.m`](PsychDemos/MovieDemos/PlayDualMoviesDemo.m) | 두 동영상 동시 재생 | 두 개의 동영상 파일을 동시에 열어 나란히 동기화 재생하는 데모 |
| [`PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo1.m`](PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo1.m) | 끊김 없는 연속 재생 v1 | 단일 화면에서 다음 동영상을 미리 준비해 틈 없이 전환·재생하는 데모 |
| [`PsychDemos/MovieDemos/DetectionRTInVideoDemo.m`](PsychDemos/MovieDemos/DetectionRTInVideoDemo.m) | 동영상 중 반응시간 측정 | 동영상 재생과 동시에 시각 탐지 자극·키 입력 반응시간을 측정하는 데모 |
| [`PsychDemos/MovieDemos/LoadMovieIntoTexturesDemo.m`](PsychDemos/MovieDemos/LoadMovieIntoTexturesDemo.m) | 동영상 전체 프레임 Texture 로드 | 동영상의 모든 프레임을 미리 `Texture` 배열로 읽어 둔 뒤 고속 재생하는 데모 |
| [`PsychDemos/MovieDemos/PlayMoviesDemo.m`](PsychDemos/MovieDemos/PlayMoviesDemo.m) | 다기능 동영상 재생기 | 재생 속도·음량·반복·키보드 탐색 등 동영상 재생 전반을 제어하는 표준 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/Contents.m`](PsychDemos/OpenGL4MatlabDemos/Contents.m) | OpenGL 3D 데모 목차 | MATLAB용 OpenGL(MOGL) 3D 그래픽스 데모 폴더(`OpenGL4MatlabDemos/`) 안내 |
| [`PsychDemos/OpenGL4MatlabDemos/UtahTeapotDemo.m`](PsychDemos/OpenGL4MatlabDemos/UtahTeapotDemo.m) | 3D 유타 주전자 회전 | MOGL의 `glutSolidTeapot`으로 조명·음영이 적용된 3D 주전자를 회전시키는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/FloatTextureDemo.m`](PsychDemos/OpenGL4MatlabDemos/FloatTextureDemo.m) | OpenGL 부동소수점 텍스처 | 32비트 부동소수점 OpenGL 텍스처를 생성해 3D 사각형에 매핑하는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/SpinningMovieCube.m`](PsychDemos/OpenGL4MatlabDemos/SpinningMovieCube.m) | 3D 정육면체 동영상 텍스처 | 회전하는 3D 정육면체의 각 면에 실시간 동영상 프레임을 텍스처로 입혀 재생하는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/GLSLDemo.m`](PsychDemos/OpenGL4MatlabDemos/GLSLDemo.m) | OpenGL GLSL 셰이더 | 버텍스·프래그먼트 GLSL 셰이더를 불러와 3D 주전자에 동적 조명·효과를 입히는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/SpinningCubeDemo.m`](PsychDemos/OpenGL4MatlabDemos/SpinningCubeDemo.m) | 3D 회전 정육면체 | OpenGL 기본 조명과 면(face) 색상을 이용해 3D 정육면체를 회전시키는 입문 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/CylinderAnnulusOpenGLDemo.m`](PsychDemos/OpenGL4MatlabDemos/CylinderAnnulusOpenGLDemo.m) | 3D 원통 · 고리 자극 | `gluCylinder`와 `gluDisk`로 3D 원통·원형 고리(annulus) 시각 자극을 그리는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/ShepardZoomDemo.m`](PsychDemos/OpenGL4MatlabDemos/ShepardZoomDemo.m) | 셰퍼드 줌(무한 확대) 착시 | 무한히 확대·축소되는 것처럼 보이는 3D 원통 착시 자극(Shepard Zoom) 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/SuperShapeDemo.m`](PsychDemos/OpenGL4MatlabDemos/SuperShapeDemo.m) | 3D 수퍼셰이프 모핑 | Superformula 기반 3D 유기체 형태를 실시간으로 변형(morphing)해 렌더링하는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphTextureDemo.m`](PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphTextureDemo.m) | 3D 텍스처 메쉬 모핑 | 여러 3D 형태 키(key shape)와 표면 텍스처를 보간해 실시간 모핑하는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/FDFDemo.m`](PsychDemos/OpenGL4MatlabDemos/FDFDemo.m) | 3D 점 형태소(Form-from-Motion) | OpenGL 3D 표면 위에 점을 흩뿌려 움직임으로부터 3D 형태를 지각하는 FDF 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/VRHMDDemo1.m`](PsychDemos/OpenGL4MatlabDemos/VRHMDDemo1.m) | VR HMD 3D 양안 렌더링 | `PsychVRHMD`로 가상현실 헤드셋 양안 시차·헤드 트래킹 기반 3D 장면을 렌더링하는 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphDemo.m`](PsychDemos/OpenGL4MatlabDemos/MorphDemo/MorphDemo.m) | 3D 메쉬 모핑(`MorphDemo`) | 텍스처 없이 기본 3D 형태 키(key shape)들을 실시간 보간해 변형하는 모핑 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m`](PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m) | 3D OpenGL 최소 입문 · 지구본 | MOGL로 3D 조명·텍스처 매핑된 회전 지구본을 띄우는 가장 기본적인 3D 입문 데모 |
| [`PsychDemos/OpenGL4MatlabDemos/DrawDots3DDemo.m`](PsychDemos/OpenGL4MatlabDemos/DrawDots3DDemo.m) | 3D 점 구름(`DrawDots3D`) | `moglDrawDots3D`로 수천 개의 3D 점을 입체 투시 투영으로 빠르게 그리는 데모 |
| [`PsychDemos/PsychExampleExperiments/Contents.m`](PsychDemos/PsychExampleExperiments/Contents.m) | 예제 실험 목차 | 완전한 심리학 실험 구조 예제 폴더(`PsychExampleExperiments/`) 안내 |
| [`PsychDemos/ErrorCatchDemo.m`](PsychDemos/ErrorCatchDemo.m) | `try-catch` 예외 처리 | 실험 중 오류 발생 시 `sca`로 화면을 안전하게 닫고 오류를 재전달하는 `try-catch` 패턴 데모 |
| [`PsychDemos/NomogramDemo.m`](PsychDemos/NomogramDemo.m) | 색각 노모그램(Nomogram) 계산 | `PhotopigmentNomogram`으로 시세포 분광 감도 곡선을 계산해 플롯하는 데모 |
| [`PsychDemos/ImageWarpingDemo.m`](PsychDemos/ImageWarpingDemo.m) | 이미지 와핑(기하학적 왜곡) | 제어점 격자(`CreateUniformGrid`)를 변형해 이미지를 실시간 기하학 왜곡(warping)하는 데모 |
| [`PsychDemos/ProceduralSquareWaveDemo.m`](PsychDemos/ProceduralSquareWaveDemo.m) | 절차적 사각파(Square-Wave) 격자 | `CreateProceduralSquareWaveGrating`으로 날카로운 경계의 사각파 격자를 그리는 데모 |
| [`PsychDemos/KinectDemo.m`](PsychDemos/KinectDemo.m) | Kinect 깊이·컬러 캡처 | `PsychKinect`로 Microsoft Kinect의 RGB 영상과 깊이(depth) 맵을 실시간 출력하는 데모 |
| [`PsychDemos/MouseTraceDemo3.m`](PsychDemos/MouseTraceDemo3.m) | 마우스 궤적 그리기 v3 | 오프스크린 창 없이 `DrawLines` 배열 버퍼로 마우스 궤적을 그리는 최적화 데모 |
| [`PsychDemos/SimpleSoundScheduleDemo.m`](PsychDemos/SimpleSoundScheduleDemo.m) | 오디오 스케줄 예약 재생 | `PsychPortAudio('UseSchedule')`로 여러 사운드 버퍼를 끊김 없이 예약·순차 재생하는 데모 |
| [`PsychDemos/StereoViewer.m`](PsychDemos/StereoViewer.m) | 스테레오 이미지 뷰어 | 좌안·우안용 스테레오 이미지를 불러와 양안 분리 화면에 출력하는 기본 뷰어 데모 |
| [`PsychDemos/FitGammaDemo.m`](PsychDemos/FitGammaDemo.m) | 모니터 감마(Gamma) 곡선 피팅 | 측정한 휘도 데이터에 멱함수·다항식 감마 보정 곡선을 피팅하고 플롯하는 데모 |
| [`PsychDemos/BasicSoundChannelHoppingDemo.m`](PsychDemos/BasicSoundChannelHoppingDemo.m) | 다채널 오디오 채널 호핑 | `PsychPortAudio` 다채널 장치에서 지정한 출력 채널로 순차적으로 비프음을 내보내는 데모 |
| [`PsychDemos/ValetonVanNorrenDemo.m`](PsychDemos/ValetonVanNorrenDemo.m) | Valeton–Van Norren 수용체 모델 | 원추세포 비선형 반응(Valeton & Van Norren) 모델을 계산·시각화하는 데모 |
| [`PsychDemos/ArcDemo.m`](PsychDemos/ArcDemo.m) | 호(Arc) · 부채꼴 그리기 | `Screen('FillArc')`와 `Screen('FrameArc')`로 다양한 각도·색상의 호와 부채꼴을 그리는 데모 |
| [`PsychDemos/SadowskiDemo.m`](PsychDemos/SadowskiDemo.m) | 색각 순응 · 사도우스키 착시 | 보색 잔상·색각 순응 효과를 이용한 Sadowski 색채 착시 데모 |
| [`PsychDemos/ImageUndistortionDemo.m`](PsychDemos/ImageUndistortionDemo.m) | 렌즈·모니터 왜곡 보정 | 미리 측정한 보정 맵으로 이미지의 기하학적 왜곡을 실시간 역보정해 출력하는 데모 |
| [`PsychDemos/ProceduralSmoothedDiscMaskDemo.m`](PsychDemos/ProceduralSmoothedDiscMaskDemo.m) | 절차적 원형 마스크(Smooth Disc) | `CreateProceduralSmoothedDisc`로 가장자리가 부드러운 원형 마스크 자극을 그리는 데모 |
| [`PsychDemos/ProceduralSmoothedApertureSineGratingDemo.m`](PsychDemos/ProceduralSmoothedApertureSineGratingDemo.m) | 절차적 부드러운 개구부 사인파 격자 | `CreateProceduralSmoothedApertureSineGrating`으로 원형 개구부가 적용된 격자를 그리는 데모 |
| [`PsychDemos/SpriteDemo.m`](PsychDemos/SpriteDemo.m) | 스프라이트 애니메이션 | 오프스크린 텍스처 스프라이트를 화면에 이동·애니메이션으로 그리는 데모 |
| [`PsychDemos/DrawManuallyAntiAliasedTextDemo.m`](PsychDemos/DrawManuallyAntiAliasedTextDemo.m) | 수동 안티앨리어싱 텍스트 | 오프스크린/고해상도 렌더링과 다운샘플링으로 수동 안티앨리어싱 텍스트를 그리는 데모 |
| [`PsychDemos/VideoCaptureToMatlabDemo.m`](PsychDemos/VideoCaptureToMatlabDemo.m) | 비디오 캡처 → MATLAB 배열 | 비디오 캡처 프레임을 MATLAB/Octave 행렬로 가져와 처리하는 데모 |
| [`PsychDemos/VideoDelayLoopMiniDemo.m`](PsychDemos/VideoDelayLoopMiniDemo.m) | 비디오 지연 루프 미니 데모 | 카메라 입력 영상을 텍스처 링 버퍼로 지연 재생하는 최소 루프 데모 |
| [`PsychDemos/VignettingCorrectionDemo.m`](PsychDemos/VignettingCorrectionDemo.m) | 비네팅 보정 데모 | `PsychImaging` 비네팅/휘도 균일화 보정 파이프라인 사용 예제 |
| [`PsychDemos/BlurredVideoCaptureDemo.m`](PsychDemos/BlurredVideoCaptureDemo.m) | 블러 비디오 캡처 데모 | 실시간 비디오 캡처 프레임에 셰이더 블러 효과를 적용해 출력하는 데모 |
| [`PsychDemos/DriftDemo4.m`](PsychDemos/DriftDemo4.m) | 이동 격자 데모 4 | `DrawTexture` 회전·텍스처 좌표 스크롤로 이동 사인파 격자를 그리는 데모 |
| [`PsychDemos/Contents.m`](PsychDemos/Contents.m) | PsychDemos 목차 | `PsychDemos` 폴더 내 전체 데모 파일 목록과 한 줄 요약 |
| [`PsychDemos/RaspberryPiGPIODemo.m`](PsychDemos/RaspberryPiGPIODemo.m) | Raspberry Pi GPIO 데모 | Raspberry Pi GPIO/LED 제어와 PTB 타이밍을 연동하는 데모 |
| [`PsychDemos/SimpleImageMixingDemo.m`](PsychDemos/SimpleImageMixingDemo.m) | 단순 이미지 혼합 데모 | 두 이미지를 알파 블렌딩·텍스처 연산으로 간단히 합성하는 데모 |
| [`PsychDemos/VRHMDDemo.m`](PsychDemos/VRHMDDemo.m) | VR HMD 기본 데모 | `PsychVRHMD`로 가상현실 헤드셋에 스테레오 장면을 렌더링하는 데모 |
| [`PsychDemos/MandelbrotDemo.m`](PsychDemos/MandelbrotDemo.m) | 망델브로트 셰이더 데모 | GLSL 프래그먼트 셰이더로 망델브로트 집합을 실시간 렌더링하는 데모 |
| [`PsychDemos/IsomerizationsInDishDemo.m`](PsychDemos/IsomerizationsInDishDemo.m) | 배양 접시 이성질화 데모 | 망막 광수용체 이성질화율 계산을 시연하는 데모 (Psychtoolbox 색각/생물물리 도구) |
| [`PsychDemos/MinExpEntStairDemo.m`](PsychDemos/MinExpEntStairDemo.m) | 최소 기대 엔트로피 계단법 | 베이지안 적응형 정신물리학 계단법(`MinExpEntStair`) 사용 예제 |
| [`PsychDemos/VideoOfflineCaptureDemo.m`](PsychDemos/VideoOfflineCaptureDemo.m) | 오프라인 비디오 녹화 데모 | 비디오 캡처 영상을 디스크 동영상 파일로 녹화·저장하는 데모 |
| [`PsychDemos/ExpandingRingsDemo.m`](PsychDemos/ExpandingRingsDemo.m) | 확장 링 애니메이션 | 시간에 따라 반지름이 커지는 동심원 링을 부드럽게 그리는 데모 |
| [`PsychDemos/ProceduralSmoothedDiscsDemo.m`](PsychDemos/ProceduralSmoothedDiscsDemo.m) | 절차적 부드러운 원판 데모 | `CreateProceduralSmoothedDisc`로 안티앨리어싱된 원판 다발을 그리는 데모 |
| [`PsychDemos/DrawMirroredTextDemo.m`](PsychDemos/DrawMirroredTextDemo.m) | 좌우 반전 텍스트 데모 | 텍스처 변환 행렬로 거울상(반전) 텍스트를 렌더링하는 데모 |
| [`PsychDemos/ProceduralColorGratingDemo.m`](PsychDemos/ProceduralColorGratingDemo.m) | 절차적 컬러 격자 데모 | `CreateProceduralColorGrating`으로 색대비 사인파 격자를 그리는 데모 |
| [`PsychDemos/SimpleHDRLinuxStereoDemo.m`](PsychDemos/SimpleHDRLinuxStereoDemo.m) | Linux HDR 스테레오 데모 | Linux Vulkan/OpenGL HDR 환경에서 스테레오 출력 파이프라인을 시연하는 데모 |
| [`PsychDemos/ProceduralNoiseDemo.m`](PsychDemos/ProceduralNoiseDemo.m) | 절차적 노이즈 데모 | `CreateProceduralNoise` GPU 셰이더로 실시간 2D 노이즈 자극을 생성하는 데모 |
| [`PsychDemos/DriftDemo3.m`](PsychDemos/DriftDemo3.m) | 이동 격자 데모 3 | OpenGL 텍스처 래핑과 셰이더/텍스처 좌표 이동으로 이동 사인파 격자를 그리는 데모 |
| [`PsychDemos/ClutAnimDemo.m`](PsychDemos/ClutAnimDemo.m) | CLUT 색상표 애니메이션 | 하드웨어 감마/CLUT 테이블을 갱신해 색상 순환 애니메이션을 구현하는 데모 |
| [`PsychDemos/SimpleHDRDemo.m`](PsychDemos/SimpleHDRDemo.m) | 단순 HDR 출력 데모 | `PsychImaging` HDR 파이프라인으로 고동적범위(HDR10/scRGB) 자극을 출력하는 데모 |
| [`PsychDemos/AudioTunnel3DDemo.m`](PsychDemos/AudioTunnel3DDemo.m) | 3D 오디오 터널 데모 | OpenGL 3D 터널 시각 자극과 OpenAL 3D 공간 음향을 결합한 데모 |
| [`PsychDemos/AlphaRotateDemo.m`](PsychDemos/AlphaRotateDemo.m) | 알파 회전 격자 데모 | 알파 블렌딩과 회전을 조합해 가보/격자 자극을 겹쳐 그리는 데모 |
| [`PsychDemos/AudioTunnel3DDemo2.m`](PsychDemos/AudioTunnel3DDemo2.m) | 3D 오디오 터널 데모 2 | `PsychPortAudio`와 OpenGL 3D 터널 시각 자극을 동기화한 공간 음향 데모 |
| [`PsychDemos/DriftDemo5.m`](PsychDemos/DriftDemo5.m) | 이동 격자 데모 5 | `Screen('DrawTexture')` 두 겹 알파 블렌딩으로 대조도/격자 중첩을 구현하는 데모 |
| [`PsychDemos/VideoCaptureDemo.m`](PsychDemos/VideoCaptureDemo.m) | 실시간 비디오 캡처 데모 | 카메라 라이브 영상을 캡처해 화면에 실시간 재생하고 파라미터를 제어하는 데모 |
| [`PsychDemos/StereoDemo.m`](PsychDemos/StereoDemo.m) | 스테레오 양안시 데모 | 다양한 스테레오 모드(셔터, 아나글리프, 듀얼 디스플레이 등)로 양안 자극을 제시하는 데모 |
| [`PsychDemos/DriftDemo6.m`](PsychDemos/DriftDemo6.m) | 이동 격자 데모 6 | 두 개의 독립 회전·이동 사인파 격자를 알파 블렌딩으로 합성해 플레이드 패턴을 만드는 데모 |
| [`PsychDemos/DKLDemo.m`](PsychDemos/DKLDemo.m) | DKL 색공간 데모 | Derrington-Krauskopf-Lennie(DKL) 색공간 변환과 색대비 자극을 시연하는 데모 |
| [`PsychDemos/BlurredMipmapDemo.m`](PsychDemos/BlurredMipmapDemo.m) | 밉맵 블러 데모 | OpenGL 밉맵 레벨 선택(`GL_LINEAR_MIPMAP_LINEAR`)으로 이미지 블러를 시연하는 데모 |
| [`PsychDemos/SimpleVoiceTriggerDemo.m`](PsychDemos/SimpleVoiceTriggerDemo.m) | 단순 음성 트리거 데모 | `PsychPortAudio` 입력 음량 임계값으로 음성 반응 시점(Voice Onset)을 측정하는 데모 |
| [`PsychDemos/MultiTouchMinimalDemo.m`](PsychDemos/MultiTouchMinimalDemo.m) | 멀티터치 최소 데모 | `TouchQueueCreate`/`TouchEventGet`으로 터치 입력 좌표를 실시간 추적하는 데모 |
| [`PsychDemos/DotRotDemo.m`](PsychDemos/DotRotDemo.m) | 회전 점 자극 데모 | 동심원 상의 점들이 회전하는 운동 자극을 `DrawDots`로 렌더링하는 데모 |
| [`PsychDemos/ReceivingTriggerFromSerialPortDemo.m`](PsychDemos/ReceivingTriggerFromSerialPortDemo.m) | 시리얼 포트 트리거 수신 데모 | `IOPort`로 fMRI/외부 장비 시리얼 트리거 신호를 대기·수신하는 데모 |
| [`PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.m`](PsychDemos/ContrastModulatedNoiseTheElegantStyleDemo.m) | 대비 변조 노이즈 (우아한 방식) | `CreateProceduralNoise`와 셰이더 변조로 2차(대비 변조) 노이즈 자극을 그리는 데모 |
| [`PsychDemos/ARToolkitDemo.m`](PsychDemos/ARToolkitDemo.m) | ARToolkit 마커 추적 데모 | `PsychCV` ARToolkit으로 카메라 영상 내 3D 마커 위치·자세를 실시간 추적하는 데모 |
| [`PsychDemos/VideoIPWebcamCaptureDemo.m`](PsychDemos/VideoIPWebcamCaptureDemo.m) | IP 웹캠 비디오 캡처 데모 | GStreamer 스트리밍 파이프라인을 통해 네트워크 IP 카메라 영상을 캡처·재생하는 데모 |
| [`PsychDemos/MultiTouchPinchDemo.m`](PsychDemos/MultiTouchPinchDemo.m) | 멀티터치 핀치 줌 데모 | 두 손가락 핀치/회전 제스처로 이미지 크기와 각도를 실시간 조작하는 데모 |
| [`PsychDemos/CalDemo.m`](PsychDemos/CalDemo.m) | 디스플레이 캘리브레이션 데모 | 감마 테이블과 분광 복사계 캘리브레이션 데이터를 불러와 색상을 보정·검증하는 데모 |
| [`PsychDemos/DrawHighQualityUnicodeTextDemo.m`](PsychDemos/DrawHighQualityUnicodeTextDemo.m) | 고품질 유니코드 텍스트 데모 | `DrawFormattedText2` 등 고품질 폰트 렌더러로 다국어 유니코드 텍스트를 그리는 데모 |
| [`PsychDemos/PanelFitterDemo.m`](PsychDemos/PanelFitterDemo.m) | 패널 피터 스케일링 데모 | `PsychImaging` PanelFitter로 고정 해상도 백버퍼를 디스플레이 패널에 스케일링·매핑하는 데모 |
| [`PsychDemos/MultiTouchDemo.m`](PsychDemos/MultiTouchDemo.m) | 멀티터치 궤적 데모 | 터치스크린/트랙패드 멀티터치 이벤트를 추적해 실시간 궤적과 ID를 시각화하는 데모 |
| [`PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.m`](PsychDemos/ContrastModulatedNoiseTheClumsyStyleDemo.m) | 대비 변조 노이즈 (전통 방식) | 셰이더 없이 2D 텍스처 합성과 알파 블렌딩으로 대비 변조 노이즈를 구현하는 비교 데모 |
| [`PsychDemos/ProceduralGarboriumDemo.m`](PsychDemos/ProceduralGarboriumDemo.m) | 절차적 가보 패치 군집 데모 | `CreateProceduralGabor`와 `DrawTextures`로 수백 개 가보 패치를 고속 렌더링하는 데모 |
| [`PsychDemos/BasicSoundPhaseShiftDemo.m`](PsychDemos/BasicSoundPhaseShiftDemo.m) | 기본 사운드 위상 편이 데모 | `PsychPortAudio`로 양이(좌/우) 위상 차·음압 차를 가진 순음을 실시간 생성하는 데모 |
| [`PsychDemos/DatarecordingFromSerialPortDemo.m`](PsychDemos/DatarecordingFromSerialPortDemo.m) | 시리얼 포트 데이터 녹화 데모 | `IOPort` 백그라운드 비동기 로깅으로 외부 장비 시리얼 데이터를 연속 기록하는 데모 |
| [`PsychDemos/DotDemoStencil.m`](PsychDemos/DotDemoStencil.m) | 스텐실 마스크 점 자극 데모 | OpenGL 스텐실 버퍼로 원형·임의 영역을 마스킹해 RDK 점 자극을 그리는 데모 |
| [`PsychDemos/VideoDVCamCaptureDemo.m`](PsychDemos/VideoDVCamCaptureDemo.m) | DV/FireWire 카메라 캡처 데모 | Linux/macOS에서 FireWire DV 캠코더 및 고속 카메라 영상을 캡처·재생하는 데모 |
| [`PsychDemos/FastFilteredNoiseDemo.m`](PsychDemos/FastFilteredNoiseDemo.m) | 고속 공간 필터 노이즈 데모 | GPU FFT(`convolve`/`PsychImaging` 또는 셰이더)로 실시간 대역통과 필터링된 노이즈를 그리는 데모 |
| [`PsychDemos/ImagingStereoMoviePlayer.m`](PsychDemos/ImagingStereoMoviePlayer.m) | 스테레오 동영상 플레이어 | `PsychImaging` 스테레오 파이프라인으로 좌/우 안구용 동영상을 동기 재생하는 데모 |
| [`PsychDemos/ApriltagsDemo.m`](PsychDemos/ApriltagsDemo.m) | AprilTags 마커 추적 데모 | 카메라 영상에서 AprilTag 피듀셜 마커 ID와 3D 자세를 검출·추적하는 데모 |
| [`PsychDemos/BubbleDemo.m`](PsychDemos/BubbleDemo.m) | 버블(가우시안 창) 시지각 데모 | 마우스/시선 위치 주변만 가우시안 버블 마스크로 노출해 시지각 탐색을 구현하는 데모 |
| [`PsychDemos/BasicSoundScheduleDemo.m`](PsychDemos/BasicSoundScheduleDemo.m) | 고급 사운드 스케줄 데모 | `PsychPortAudio` 사운드 스케줄 기능으로 정밀 시각 동기화 오디오 시퀀스를 재생하는 데모 |
| [`PsychDemos/GazeContingentDemo.m`](PsychDemos/GazeContingentDemo.m) | 시선 연동(Gaze-Contingent) 데모 | 마우스/아이트래커 위치에 따라 화면 중심와·주변부 이미지를 실시간 합성해 보여주는 데모 |
| [`PsychDemos/RenderDemo.m`](PsychDemos/RenderDemo.m) | 색각 렌더링 데모 | 분광 데이터와 디스플레이 RGB 보정 행렬을 이용해 물리 기반 색각 자극을 렌더링하는 데모 |
| [`PsychDemos/VideoRecordingDemo.m`](PsychDemos/VideoRecordingDemo.m) | 비디오·오디오 녹화 데모 | GStreamer 파이프라인으로 카메라 영상과 마이크 오디오를 파일로 녹화·저장하는 데모 |
| [`PsychDemos/DatarecordingFromISCANDemo.m`](PsychDemos/DatarecordingFromISCANDemo.m) | ISCAN 아이트래커 시리얼 녹화 데모 | `IOPort`를 통해 ISCAN 시선 추적기의 실시간 시리얼 데이터를 비동기 기록하는 데모 |
| [`PsychDemos/PsychRTBoxDemo.m`](PsychDemos/PsychRTBoxDemo.m) | RTBox 반응시간 박스 데모 | `PsychRTBox` 하드웨어 반응 상자를 이용한 밀리초 정밀 반응시간·트리거 측정 데모 |
| [`PsychDemos/HDRMinimalisticOpenGLDemo.m`](PsychDemos/HDRMinimalisticOpenGLDemo.m) | HDR 최소 OpenGL 3D 데모 | `PsychImaging` HDR 파이프라인 위에서 3D OpenGL 지구를 렌더링하는 최소 데모 |
| [`PsychDemos/BasicAMAndMixScheduleDemo.m`](PsychDemos/BasicAMAndMixScheduleDemo.m) | 오디오 AM 변조·믹싱 스케줄 데모 | `PsychPortAudio` 슬레이브 채널·사운드 스케줄을 이용해 진폭 변조(AM)와 다중 채널 믹싱을 구현하는 데모 |
| [`PsychDemos/Kinect3DDemo.m`](PsychDemos/Kinect3DDemo.m) | Kinect 3D 포인트 클라우드 데모 | `PsychKinect` 컬러·깊이 맵으로 3D 포인트 클라우드·메시 장면을 OpenGL로 실시간 렌더링하는 데모 |
| [`PsychDemos/VideoTextureExtractionDemo.m`](PsychDemos/VideoTextureExtractionDemo.m) | 비디오 텍스처 추출 데모 | 재생 중인 동영상 프레임을 OpenGL 텍스처로 추출해 MATLAB 행렬·후처리에 활용하는 데모 |
| [`PsychDemos/IsomerizationsInEyeDemo.m`](PsychDemos/IsomerizationsInEyeDemo.m) | 안구 내 광수용체 이성질화 데모 | 사람 눈 광학·색각 모델을 바탕으로 자극 스펙트럼에 따른 원추·간상세포 이성질화율을 계산하는 데모 |
| [`PsychDemos/VideoMultiCameraCaptureDemo.m`](PsychDemos/VideoMultiCameraCaptureDemo.m) | 다중 카메라 동시 캡처 데모 | 여러 대의 비디오 카메라 입력 스트림을 동시에 열어 다중 화면/텍스처로 캡처·표시하는 데모 |
| [`PsychDemos/ImagingStereoDemo.m`](PsychDemos/ImagingStereoDemo.m) | 이미징 파이프라인 스테레오 데모 | `PsychImaging` 스테레오 모드로 양안 자극·좌우 안구 분할 및 3D 시차 실험을 구성하는 표준 데모 |
| [`PsychDemos/VideoPluginCaptureDemo.m`](PsychDemos/VideoPluginCaptureDemo.m) | 비디오 플러그인 캡처 데모 | GStreamer 커스텀 비디오 처리 플러그인을 PTB 캡처 엔진에 연결해 실시간 변환·출력하는 데모 |
| [`PsychDemos/HDRDebugViewer.m`](PsychDemos/HDRDebugViewer.m) | HDR 디버그 뷰어 | OpenEXR/HDR 이미지의 색역·최대 휘도(Nit)·PQ/HLG 메타데이터를 점검·시각화하는 디버깅 뷰어 |
| [`PsychDemos/DelayedSoundFeedbackDemo.m`](PsychDemos/DelayedSoundFeedbackDemo.m) | 지연 청각 피드백(DAF) 데모 | `PsychPortAudio` 전이중 오디오로 말소리 입력을 정밀 지연시켜 되돌려주는 청각 피드백 데모 |
| [`PsychDemos/TurnTableDemo.m`](PsychDemos/TurnTableDemo.m) | 턴테이블 3D 회전 자극 데모 | 마우스/자동 회전으로 3D 모델과 광원을 턴테이블처럼 회전시키며 렌더링하는 데모 |
| [`PsychDemos/HDRViewer.m`](PsychDemos/HDRViewer.m) | HDR 이미지 뷰어 | OpenEXR 등 고동적범위(HDR) 이미지를 불러와 톤매핑·노출·HDR 디스플레이 모드로 감상·분석하는 뷰어 |

## 번역 완료 목록 (`PsychDocumentation/`)

| 파일 | 핵심 주제 | 한 줄 설명 |
|---|---|---|
| [`PsychDocumentation/SyncTrouble.m`](PsychDocumentation/SyncTrouble.m) | 수직 동기화(Sync) 문제 해결 | VBL 동기화 실패 원인, OS·드라이버별 해결책, 타이밍 테스트 및 디버깅 가이드 |
| [`PsychDocumentation/MultiDisplaySetups.m`](PsychDocumentation/MultiDisplaySetups.m) | 다중 디스플레이 설정 안내 | 멀티 모니터 환경에서의 자극 제시·타이밍 이슈와 `Screen` 화면 번호 구성 안내 |
| [`PsychDocumentation/RetinaDisplay.m`](PsychDocumentation/RetinaDisplay.m) | Retina / HiDPI 디스플레이 안내 | macOS Retina 및 고해상도(HiDPI) 디스플레이에서의 픽셀 스케일링·좌표계·`PsychImaging` 설정 가이드 |
| [`PsychDocumentation/BeampositionQueries.m`](PsychDocumentation/BeampositionQueries.m) | 빔 포지션 쿼리(Beamposition) 안내 | GPU 스캔라인 빔 위치 조회를 통한 VBL 타임스탬프 정밀 측정 원리와 OS·하드웨어별 제약·해결 가이드 |
| [`PsychDocumentation/VRRSupport.m`](PsychDocumentation/VRRSupport.m) | 가변 주사율(VRR / FreeSync·G-Sync) 안내 | FreeSync/Adaptive Sync/G-Sync 기반 가변 주사율 디스플레이에서의 미세 타이밍 제어 및 설정 가이드 |
| [`PsychDocumentation/HybridGraphics.m`](PsychDocumentation/HybridGraphics.m) | 하이브리드 그래픽스(Optimus 등) 안내 | 내장·외장 GPU 전환(Optimus/Enduro/Switchable Graphics) 노트북에서의 타이밍·동기화 이슈와 해결 방법 |
| [`PsychDocumentation/AntiAliasing.m`](PsychDocumentation/AntiAliasing.m) | 안티앨리어싱(Anti-Aliasing) 기법 | `Screen('OpenWindow')`의 `multisample`을 활용한 Multisampling/Supersampling(FSAA) 원리와 성능·메모리 트레이드오프 안내 |
| [`PsychDocumentation/ConserveVRAMSettings.m`](PsychDocumentation/ConserveVRAMSettings.m) | VRAM 절약·드라이버 워크어라운드 플래그 | `Screen('Preference','ConserveVRAM',mode)`의 비트 플래그별 하드웨어·드라이버 문제 우회 설정과 주의점 안내 |
| [`PsychDocumentation/Contents.m`](PsychDocumentation/Contents.m) | PsychDocumentation 폴더 목차 | PsychDocumentation 폴더의 도움말 파일과 주제별 문서 안내 |
| [`PsychDocumentation/DisplayOutputMappings.m`](PsychDocumentation/DisplayOutputMappings.m) | 디스플레이 출력 매핑(crtc·MUX) 안내 | 멀티 디스플레이 환경에서 GPU 출력 커넥터와 crtc 매핑 문제의 원인과 `Screen('Preference','ScreenToHead')` 해결 방법 |
| [`PsychDocumentation/DrawTextEncodingLocaleSettings.m`](PsychDocumentation/DrawTextEncodingLocaleSettings.m) | 텍스트 인코딩·로캘 설정 | 유니코드/UTF-8 문자열을 `Screen('DrawText')`에 전달하기 위한 인코딩·언어 설정과 데모 코드 |
| [`PsychDocumentation/DrawTextPlugin.m`](PsychDocumentation/DrawTextPlugin.m) | DrawText 플러그인 텍스트 렌더러 문제 해결 | FreeType-2/FontConfig 기반 `Screen('DrawText')` 플러그인 로더의 OS별 설치·캐시 삭제·문제 해결 안내 |
| [`PsychDocumentation/GStreamer.m`](PsychDocumentation/GStreamer.m) | GStreamer 미디어 프레임워크 설치 안내 | 멀티미디어 재생·녹화·캡처와 macOS/Windows 텍스트 렌더링에 필요한 GStreamer 버전·설치·문제 해결 안내 |
| [`PsychDocumentation/InstallKinect.m`](PsychDocumentation/InstallKinect.m) | Kinect 드라이버 설치 안내 | Windows/Linux/macOS에서 Kinect(OpenKinect·libfreenect) 드라이버 설치와 `InstallKinect` 스크립트 사용법 |
| [`PsychDocumentation/LinuxGameMode.m`](PsychDocumentation/LinuxGameMode.m) | Linux GameMode 성능 최적화 안내 | `Priority(n)`과 `gamemode` 패키지로 Linux 실시간 성능·CPU/GPU 최적화를 설정하는 방법 |
| [`PsychDocumentation/NVision3D.m`](PsychDocumentation/NVision3D.m) | NVidia NVision 스테레오 안경 지원 안내 | USB 셔터 안경(NVision stereo kit)용 `stereomode 1/11` 설정과 Linux `PsychLinuxConfiguration`·`nvstusb` 설정 단계 |
| [`PsychDocumentation/OpenXR.m`](PsychDocumentation/OpenXR.m) | OpenXR VR/XR 지원 설정 안내 | Psychtoolbox OpenXR 런타임(MonadoXR·SteamVR·OculusVR) 설정, 지원 확장 기능, 시선 추적·타임스탬프 제약 안내 |
| [`PsychDocumentation/ProceduralShadingAPI.m`](PsychDocumentation/ProceduralShadingAPI.m) | 절차적 셰이딩 API(파라미터·GLSL 속성) 안내 | 절차적 셰이더에 데이터를 전달하는 방법과 `srcRect`·`dstRect`·`modulateColor`·`auxParameters` 등 버텍스 속성 설명 |
| [`PsychDocumentation/PsychPaidSupportAndServices.m`](PsychDocumentation/PsychPaidSupportAndServices.m) | 유료 지원·커뮤니티 멤버십 안내 | `PsychPaidSupportAndServices` 함수로 유료 지원 멤버십 라이선스 확인과 인증 토큰 생성, Psychtoolbox 후원 배경 설명 |
| [`PsychDocumentation/PsychtoolboxKernelDriver.m`](PsychDocumentation/PsychtoolboxKernelDriver.m) | PsychtoolboxKernelDriver(OS-X 커널 드라이버) 안내 | macOS용 저수준 커널 확장(kext) 드라이버의 설치·업그레이드·SIP 설정과 GPU별 지원 기능 안내 |
| [`PsychDocumentation/RaspberryPiSetup.m`](PsychDocumentation/RaspberryPiSetup.m) | RaspberryPi 설정·최적화 안내 | RaspberryPi 2~5에서 RPi OS 설정, Full HD/4K 출력, 오디오·GPIO·H264 재생 최적화 방법 |
| [`PsychDocumentation/TouchInput.m`](PsychDocumentation/TouchInput.m) | 터치 입력 장치 지원 안내 | Linux X11/Windows에서 터치스크린·터치패드 입력을 위한 `TouchQueue`/`TouchEvent` 함수와 드라이버 설정 안내 |
| [`PsychDocumentation/UseTheSource.m`](PsychDocumentation/UseTheSource.m) | Psychtoolbox 소스 코드 접근 안내 | GitHub/Git 저장소에서 C 소스 코드(MEX)를 받고 `trunk`/`beta` 브랜치를 이해하는 방법 |
| [`PsychDocumentation/VideoRecording.m`](PsychDocumentation/VideoRecording.m) | 비디오 녹화 파라미터·코덱 설정 안내 | GStreamer/DC1394 기반 녹화의 고수준·저수준 코덱·비트레이트·프로파일·멀티플렉서 설정 안내 |

## 공식 문서 한국어 요약 가이드 (`docs/`)

공식 `psychtoolbox.org` 함수 문서를 전문 복제하지 않고 핵심 동작·인자·주의사항 중심으로 재구성한 한국어 설명·요약 가이드입니다. 현재 **16개 섹션(하위 폴더 포함 18개 경로), 총 1,578개** 문서가 수록되어 있습니다. (Issue #4, #44, #47 · 출처·검증 한계는 [`ATTRIBUTION.md`](ATTRIBUTION.md) 참고)

### 폴더별 요약 (`docs/`, 총 1,578개)

| 폴더 | 문서 수 | 주요 수록 범위 |
|---|---:|---|
| [`docs/`](docs/) (루트) | 3 | 전체 개요·이미징 파이프라인·동기화 문제 해결 ([`Overview.md`](docs/Overview.md), [`PsychImaging.md`](docs/PsychImaging.md), [`SyncTrouble.md`](docs/SyncTrouble.md)) |
| [`docs/PsychBasic/`](docs/PsychBasic/) | 72 | `GetSecs`·`WaitSecs`·`Priority`·키보드(`KbCheck`/`KbQueue`)·마우스 등 핵심 기본 함수 |
| [`docs/Screen/`](docs/Screen/) | 109 | `Screen` 하위 명령 전체 (`OpenWindow`, `Flip`, 텍스처·도형·텍스트·OpenGL·비디오 등) |
| [`docs/PsychRects/`](docs/PsychRects/) | 27 | `SetRect`·`RectCenter`·`CenterRectOnPointd`·`OffsetRect`·`IsInRect` 등 사각형 좌표 계산 유틸리티 |
| [`docs/PsychProbability/`](docs/PsychProbability/) | 32 | `Shuffle`·`RandSample`·`Sample`·`BalanceTrials`·`CoinFlip` 등 시행 무작위화·확률 분포 함수 |
| [`docs/PsychOneliners/`](docs/PsychOneliners/) | 16 | `PsychDefaultSetup`·`sca`·`WhiteIndex`·`BlackIndex`·`WrapString`·`MakeBeep` 등 핵심 입문 유틸리티 |
| [`docs/PsychAlphaBlending/`](docs/PsychAlphaBlending/) | 10 | `AlphaBlend`·`AlphaSourceTerm`·`AlphaDestinationTerm`·`MaskImageIn`/`Out` 등 알파 블렌딩·마스크 보조 함수 |
| [`docs/PsychGLImageProcessing/`](docs/PsychGLImageProcessing/) | 34 | `CreateGLOperator`·`Add2DConvolutionToGLOperator`·`BitsPlusPlus`·`CreateDisplayWarp` 등 GLSL 이미징 파이프라인 함수 |
| [`docs/Psychometric/`](docs/Psychometric/) | 25 | `ComputeWeibTAFC`·`ComputeNakaRushton`·`ComputeLogistic`·`AreaUnderROC` 등 정신물리학 함수 피팅·ROC 분석 |
| [`docs/Quest/`](docs/Quest/) | 13 | `QuestCreate`·`QuestUpdate`·`QuestQuantile`·`QuestMean`·`QuestDemo` 등 베이지안 적응형 역치 추정(QUEST) 함수 |
| [`docs/PsychStairCase/`](docs/PsychStairCase/) | 1 | `MinExpEntStair` 최소 기대 엔트로피 적응형 계단법 |
| [`docs/PsychSound/`](docs/PsychSound/) | 113 | `PsychPortAudio` 저지연 오디오 API 및 OpenAL/MOAL 3D 공간 음향 함수 |
| [`docs/PsychHardware/`](docs/PsychHardware/) | 846 | `IOPort`·`PsychHID`·Datapixx/VPixx·Eyelink·Cedrus/RTBox·VR/HMD 하위 명령 등 하드웨어 인터페이스 |
| [`docs/PsychHardware/PsychGamepad/`](docs/PsychHardware/PsychGamepad/) | 8 | 게임패드 축(`Axis*`)·방향키(`Hat*`) 상수 가이드 |
| [`docs/PsychHardware/PsychVRToolbox/`](docs/PsychHardware/PsychVRToolbox/) | 8 | `PsychVRHMD`·`PsychOpenXR`·`PsychOculusVR`·`PsychOpenHMDVR` 개요 및 테스트 문서 |
| [`docs/PsychDemos/`](docs/PsychDemos/) | 160 | 공식 `PsychDemos` 데모 스크립트별 한국어 문서 요약 |
| [`docs/PsychTests/`](docs/PsychTests/) | 80 | 타이밍·색각·동기화·하드웨어 진단용 `PsychTests` 테스트 문서 요약 |
| [`docs/PsychContributed/`](docs/PsychContributed/) | 21 | `PsychContributed` 관련 공식 웹 문서 요약 (`.m` 소스 미포함, 설명 요약만 수록) |
| **합계** | **1,578** | |

## 공식 문서 원문 충실 한국어 번역 (`docs-full-ko/`)

기존 요약 가이드(`docs/`)와 분리하여, 공식 `psychtoolbox.org/docs/` 페이지의 모든 문단·옵션·매개변수·반환값·주의사항·관련 항목을 **요약·생략 없이 원문 구조 그대로** 옮기는 원문 충실 번역 트랙입니다. (Issue #53 · 현재 **274개** 문서 완료, `docs/` 요약본과 1:1 상호 링크 연결)

| 원문 번역본 (`docs-full-ko/`) | 요약본 (`docs/`) | 대상 함수 |
|---|---|---|
| [`docs-full-ko/Screen/AddAudioBufferToMovie.md`](docs-full-ko/Screen/AddAudioBufferToMovie.md) | [`docs/Screen/AddAudioBufferToMovie.md`](docs/Screen/AddAudioBufferToMovie.md) | `Screen('AddAudioBufferToMovie')` |
| [`docs-full-ko/Screen/AddFrameToMovie.md`](docs-full-ko/Screen/AddFrameToMovie.md) | [`docs/Screen/AddFrameToMovie.md`](docs/Screen/AddFrameToMovie.md) | `Screen('AddFrameToMovie')` |
| [`docs-full-ko/Screen/AsyncFlipBegin.md`](docs-full-ko/Screen/AsyncFlipBegin.md) | [`docs/Screen/AsyncFlipBegin.md`](docs/Screen/AsyncFlipBegin.md) | `Screen('AsyncFlipBegin')` |
| [`docs-full-ko/Screen/AsyncFlipCheckEnd.md`](docs-full-ko/Screen/AsyncFlipCheckEnd.md) | [`docs/Screen/AsyncFlipCheckEnd.md`](docs/Screen/AsyncFlipCheckEnd.md) | `Screen('AsyncFlipCheckEnd')` |
| [`docs-full-ko/Screen/AsyncFlipEnd.md`](docs-full-ko/Screen/AsyncFlipEnd.md) | [`docs/Screen/AsyncFlipEnd.md`](docs/Screen/AsyncFlipEnd.md) | `Screen('AsyncFlipEnd')` |
| [`docs-full-ko/Screen/BeginOpenGL.md`](docs-full-ko/Screen/BeginOpenGL.md) | [`docs/Screen/BeginOpenGL.md`](docs/Screen/BeginOpenGL.md) | `Screen('BeginOpenGL')` |
| [`docs-full-ko/Screen/BlendFunction.md`](docs-full-ko/Screen/BlendFunction.md) | [`docs/Screen/BlendFunction.md`](docs/Screen/BlendFunction.md) | `Screen('BlendFunction')` |
| [`docs-full-ko/Screen/Close.md`](docs-full-ko/Screen/Close.md) | [`docs/Screen/Close.md`](docs/Screen/Close.md) | `Screen('Close')` |
| [`docs-full-ko/Screen/CloseAll.md`](docs-full-ko/Screen/CloseAll.md) | [`docs/Screen/CloseAll.md`](docs/Screen/CloseAll.md) | `Screen('CloseAll')` |
| [`docs-full-ko/Screen/CloseMovie.md`](docs-full-ko/Screen/CloseMovie.md) | [`docs/Screen/CloseMovie.md`](docs/Screen/CloseMovie.md) | `Screen('CloseMovie')` |
| [`docs-full-ko/Screen/CloseVideoCapture.md`](docs-full-ko/Screen/CloseVideoCapture.md) | [`docs/Screen/CloseVideoCapture.md`](docs/Screen/CloseVideoCapture.md) | `Screen('CloseVideoCapture')` |
| [`docs-full-ko/Screen/ColorRange.md`](docs-full-ko/Screen/ColorRange.md) | [`docs/Screen/ColorRange.md`](docs/Screen/ColorRange.md) | `Screen('ColorRange')` |
| [`docs-full-ko/Screen/Computer.md`](docs-full-ko/Screen/Computer.md) | [`docs/Screen/Computer.md`](docs/Screen/Computer.md) | `Screen('Computer')` |
| [`docs-full-ko/Screen/ConfigureDisplay.md`](docs-full-ko/Screen/ConfigureDisplay.md) | [`docs/Screen/ConfigureDisplay.md`](docs/Screen/ConfigureDisplay.md) | `Screen('ConfigureDisplay')` |
| [`docs-full-ko/Screen/ConstrainCursor.md`](docs-full-ko/Screen/ConstrainCursor.md) | [`docs/Screen/ConstrainCursor.md`](docs/Screen/ConstrainCursor.md) | `Screen('ConstrainCursor')` |
| [`docs-full-ko/Screen/CopyWindow.md`](docs-full-ko/Screen/CopyWindow.md) | [`docs/Screen/CopyWindow.md`](docs/Screen/CopyWindow.md) | `Screen('CopyWindow')` |
| [`docs-full-ko/Screen/CreateMovie.md`](docs-full-ko/Screen/CreateMovie.md) | [`docs/Screen/CreateMovie.md`](docs/Screen/CreateMovie.md) | `Screen('CreateMovie')` |
| [`docs-full-ko/Screen/DisplaySize.md`](docs-full-ko/Screen/DisplaySize.md) | [`docs/Screen/DisplaySize.md`](docs/Screen/DisplaySize.md) | `Screen('DisplaySize')` |
| [`docs-full-ko/Screen/DrawArc.md`](docs-full-ko/Screen/DrawArc.md) | [`docs/Screen/DrawArc.md`](docs/Screen/DrawArc.md) | `Screen('DrawArc')` |
| [`docs-full-ko/Screen/DrawDots.md`](docs-full-ko/Screen/DrawDots.md) | [`docs/Screen/DrawDots.md`](docs/Screen/DrawDots.md) | `Screen('DrawDots')` |
| [`docs-full-ko/Screen/DrawLine.md`](docs-full-ko/Screen/DrawLine.md) | [`docs/Screen/DrawLine.md`](docs/Screen/DrawLine.md) | `Screen('DrawLine')` |
| [`docs-full-ko/Screen/DrawLines.md`](docs-full-ko/Screen/DrawLines.md) | [`docs/Screen/DrawLines.md`](docs/Screen/DrawLines.md) | `Screen('DrawLines')` |
| [`docs-full-ko/Screen/DrawText.md`](docs-full-ko/Screen/DrawText.md) | [`docs/Screen/DrawText.md`](docs/Screen/DrawText.md) | `Screen('DrawText')` |
| [`docs-full-ko/Screen/DrawTexture.md`](docs-full-ko/Screen/DrawTexture.md) | [`docs/Screen/DrawTexture.md`](docs/Screen/DrawTexture.md) | `Screen('DrawTexture')` |
| [`docs-full-ko/Screen/DrawTextures.md`](docs-full-ko/Screen/DrawTextures.md) | [`docs/Screen/DrawTextures.md`](docs/Screen/DrawTextures.md) | `Screen('DrawTextures')` |
| [`docs-full-ko/Screen/DrawingFinished.md`](docs-full-ko/Screen/DrawingFinished.md) | [`docs/Screen/DrawingFinished.md`](docs/Screen/DrawingFinished.md) | `Screen('DrawingFinished')` |
| [`docs-full-ko/Screen/EndOpenGL.md`](docs-full-ko/Screen/EndOpenGL.md) | [`docs/Screen/EndOpenGL.md`](docs/Screen/EndOpenGL.md) | `Screen('EndOpenGL')` |
| [`docs-full-ko/Screen/FillArc.md`](docs-full-ko/Screen/FillArc.md) | [`docs/Screen/FillArc.md`](docs/Screen/FillArc.md) | `Screen('FillArc')` |
| [`docs-full-ko/Screen/FillOval.md`](docs-full-ko/Screen/FillOval.md) | [`docs/Screen/FillOval.md`](docs/Screen/FillOval.md) | `Screen('FillOval')` |
| [`docs-full-ko/Screen/FillPoly.md`](docs-full-ko/Screen/FillPoly.md) | [`docs/Screen/FillPoly.md`](docs/Screen/FillPoly.md) | `Screen('FillPoly')` |
| [`docs-full-ko/Screen/FillRect.md`](docs-full-ko/Screen/FillRect.md) | [`docs/Screen/FillRect.md`](docs/Screen/FillRect.md) | `Screen('FillRect')` |
| [`docs-full-ko/Screen/FinalizeMovie.md`](docs-full-ko/Screen/FinalizeMovie.md) | [`docs/Screen/FinalizeMovie.md`](docs/Screen/FinalizeMovie.md) | `Screen('FinalizeMovie')` |
| [`docs-full-ko/Screen/Flip.md`](docs-full-ko/Screen/Flip.md) | [`docs/Screen/Flip.md`](docs/Screen/Flip.md) | `Screen('Flip')` |
| [`docs-full-ko/Screen/FrameArc.md`](docs-full-ko/Screen/FrameArc.md) | [`docs/Screen/FrameArc.md`](docs/Screen/FrameArc.md) | `Screen('FrameArc')` |
| [`docs-full-ko/Screen/FrameOval.md`](docs-full-ko/Screen/FrameOval.md) | [`docs/Screen/FrameOval.md`](docs/Screen/FrameOval.md) | `Screen('FrameOval')` |
| [`docs-full-ko/Screen/FramePoly.md`](docs-full-ko/Screen/FramePoly.md) | [`docs/Screen/FramePoly.md`](docs/Screen/FramePoly.md) | `Screen('FramePoly')` |
| [`docs-full-ko/Screen/FrameRate.md`](docs-full-ko/Screen/FrameRate.md) | [`docs/Screen/FrameRate.md`](docs/Screen/FrameRate.md) | `Screen('FrameRate')` |
| [`docs-full-ko/Screen/FrameRect.md`](docs-full-ko/Screen/FrameRect.md) | [`docs/Screen/FrameRect.md`](docs/Screen/FrameRect.md) | `Screen('FrameRect')` |
| [`docs-full-ko/Screen/GetCapturedImage.md`](docs-full-ko/Screen/GetCapturedImage.md) | [`docs/Screen/GetCapturedImage.md`](docs/Screen/GetCapturedImage.md) | `Screen('GetCapturedImage')` |
| [`docs-full-ko/Screen/GetFlipInfo.md`](docs-full-ko/Screen/GetFlipInfo.md) | [`docs/Screen/GetFlipInfo.md`](docs/Screen/GetFlipInfo.md) | `Screen('GetFlipInfo')` |
| [`docs-full-ko/Screen/GetFlipInterval.md`](docs-full-ko/Screen/GetFlipInterval.md) | [`docs/Screen/GetFlipInterval.md`](docs/Screen/GetFlipInterval.md) | `Screen('GetFlipInterval')` |
| [`docs-full-ko/Screen/GetImage.md`](docs-full-ko/Screen/GetImage.md) | [`docs/Screen/GetImage.md`](docs/Screen/GetImage.md) | `Screen('GetImage')` |
| [`docs-full-ko/Screen/GetMouseHelper.md`](docs-full-ko/Screen/GetMouseHelper.md) | [`docs/Screen/GetMouseHelper.md`](docs/Screen/GetMouseHelper.md) | `Screen('GetMouseHelper')` |
| [`docs-full-ko/Screen/GetMovieImage.md`](docs-full-ko/Screen/GetMovieImage.md) | [`docs/Screen/GetMovieImage.md`](docs/Screen/GetMovieImage.md) | `Screen('GetMovieImage')` |
| [`docs-full-ko/Screen/GetMovieTimeIndex.md`](docs-full-ko/Screen/GetMovieTimeIndex.md) | [`docs/Screen/GetMovieTimeIndex.md`](docs/Screen/GetMovieTimeIndex.md) | `Screen('GetMovieTimeIndex')` |
| [`docs-full-ko/Screen/GetOpenGLDrawMode.md`](docs-full-ko/Screen/GetOpenGLDrawMode.md) | [`docs/Screen/GetOpenGLDrawMode.md`](docs/Screen/GetOpenGLDrawMode.md) | `Screen('GetOpenGLDrawMode')` |
| [`docs-full-ko/Screen/GetOpenGLTexture.md`](docs-full-ko/Screen/GetOpenGLTexture.md) | [`docs/Screen/GetOpenGLTexture.md`](docs/Screen/GetOpenGLTexture.md) | `Screen('GetOpenGLTexture')` |
| [`docs-full-ko/Screen/GetWindowInfo.md`](docs-full-ko/Screen/GetWindowInfo.md) | [`docs/Screen/GetWindowInfo.md`](docs/Screen/GetWindowInfo.md) | `Screen('GetWindowInfo')` |
| [`docs-full-ko/Screen/GlobalRect.md`](docs-full-ko/Screen/GlobalRect.md) | [`docs/Screen/GlobalRect.md`](docs/Screen/GlobalRect.md) | `Screen('GlobalRect')` |
| [`docs-full-ko/Screen/HideCursorHelper.md`](docs-full-ko/Screen/HideCursorHelper.md) | [`docs/Screen/HideCursorHelper.md`](docs/Screen/HideCursorHelper.md) | `Screen('HideCursorHelper')` |
| [`docs-full-ko/Screen/HookFunction.md`](docs-full-ko/Screen/HookFunction.md) | [`docs/Screen/HookFunction.md`](docs/Screen/HookFunction.md) | `Screen('HookFunction')` |
| [`docs-full-ko/Screen/IsOffscreen.md`](docs-full-ko/Screen/IsOffscreen.md) | [`docs/Screen/IsOffscreen.md`](docs/Screen/IsOffscreen.md) | `Screen('IsOffscreen')` |
| [`docs-full-ko/Screen/LoadCLUT.md`](docs-full-ko/Screen/LoadCLUT.md) | [`docs/Screen/LoadCLUT.md`](docs/Screen/LoadCLUT.md) | `Screen('LoadCLUT')` |
| [`docs-full-ko/Screen/LoadNormalizedGammaTable.md`](docs-full-ko/Screen/LoadNormalizedGammaTable.md) | [`docs/Screen/LoadNormalizedGammaTable.md`](docs/Screen/LoadNormalizedGammaTable.md) | `Screen('LoadNormalizedGammaTable')` |
| [`docs-full-ko/Screen/MakeTexture.md`](docs-full-ko/Screen/MakeTexture.md) | [`docs/Screen/MakeTexture.md`](docs/Screen/MakeTexture.md) | `Screen('MakeTexture')` |
| [`docs-full-ko/Screen/NominalFrameRate.md`](docs-full-ko/Screen/NominalFrameRate.md) | [`docs/Screen/NominalFrameRate.md`](docs/Screen/NominalFrameRate.md) | `Screen('NominalFrameRate')` |
| [`docs-full-ko/Screen/OpenMovie.md`](docs-full-ko/Screen/OpenMovie.md) | [`docs/Screen/OpenMovie.md`](docs/Screen/OpenMovie.md) | `Screen('OpenMovie')` |
| [`docs-full-ko/Screen/OpenOffscreenWindow.md`](docs-full-ko/Screen/OpenOffscreenWindow.md) | [`docs/Screen/OpenOffscreenWindow.md`](docs/Screen/OpenOffscreenWindow.md) | `Screen('OpenOffscreenWindow')` |
| [`docs-full-ko/Screen/OpenProxy.md`](docs-full-ko/Screen/OpenProxy.md) | [`docs/Screen/OpenProxy.md`](docs/Screen/OpenProxy.md) | `Screen('OpenProxy')` |
| [`docs-full-ko/Screen/OpenVideoCapture.md`](docs-full-ko/Screen/OpenVideoCapture.md) | [`docs/Screen/OpenVideoCapture.md`](docs/Screen/OpenVideoCapture.md) | `Screen('OpenVideoCapture')` |
| [`docs-full-ko/Screen/OpenWindow.md`](docs-full-ko/Screen/OpenWindow.md) | [`docs/Screen/OpenWindow.md`](docs/Screen/OpenWindow.md) | `Screen('OpenWindow')` |
| [`docs-full-ko/Screen/PanelFitter.md`](docs-full-ko/Screen/PanelFitter.md) | [`docs/Screen/PanelFitter.md`](docs/Screen/PanelFitter.md) | `Screen('PanelFitter')` |
| [`docs-full-ko/Screen/PixelSize.md`](docs-full-ko/Screen/PixelSize.md) | [`docs/Screen/PixelSize.md`](docs/Screen/PixelSize.md) | `Screen('PixelSize')` |
| [`docs-full-ko/Screen/PixelSizes.md`](docs-full-ko/Screen/PixelSizes.md) | [`docs/Screen/PixelSizes.md`](docs/Screen/PixelSizes.md) | `Screen('PixelSizes')` |
| [`docs-full-ko/Screen/PlayMovie.md`](docs-full-ko/Screen/PlayMovie.md) | [`docs/Screen/PlayMovie.md`](docs/Screen/PlayMovie.md) | `Screen('PlayMovie')` |
| [`docs-full-ko/Screen/Preference.md`](docs-full-ko/Screen/Preference.md) | [`docs/Screen/Preference.md`](docs/Screen/Preference.md) | `Screen('Preference')` |
| [`docs-full-ko/Screen/PreloadTextures.md`](docs-full-ko/Screen/PreloadTextures.md) | [`docs/Screen/PreloadTextures.md`](docs/Screen/PreloadTextures.md) | `Screen('PreloadTextures')` |
| [`docs-full-ko/Screen/PutImage.md`](docs-full-ko/Screen/PutImage.md) | [`docs/Screen/PutImage.md`](docs/Screen/PutImage.md) | `Screen('PutImage')` |
| [`docs-full-ko/Screen/ReadHDRImage.md`](docs-full-ko/Screen/ReadHDRImage.md) | [`docs/Screen/ReadHDRImage.md`](docs/Screen/ReadHDRImage.md) | `Screen('ReadHDRImage')` |
| [`docs-full-ko/Screen/ReadNormalizedGammaTable.md`](docs-full-ko/Screen/ReadNormalizedGammaTable.md) | [`docs/Screen/ReadNormalizedGammaTable.md`](docs/Screen/ReadNormalizedGammaTable.md) | `Screen('ReadNormalizedGammaTable')` |
| [`docs-full-ko/Screen/Rect.md`](docs-full-ko/Screen/Rect.md) | [`docs/Screen/Rect.md`](docs/Screen/Rect.md) | `Screen('Rect')` |
| [`docs-full-ko/Screen/Resolution.md`](docs-full-ko/Screen/Resolution.md) | [`docs/Screen/Resolution.md`](docs/Screen/Resolution.md) | `Screen('Resolution')` |
| [`docs-full-ko/Screen/Resolutions.md`](docs-full-ko/Screen/Resolutions.md) | [`docs/Screen/Resolutions.md`](docs/Screen/Resolutions.md) | `Screen('Resolutions')` |
| [`docs-full-ko/Screen/Screens.md`](docs-full-ko/Screen/Screens.md) | [`docs/Screen/Screens.md`](docs/Screen/Screens.md) | `Screen('Screens')` |
| [`docs-full-ko/Screen/SelectStereoDrawBuffer.md`](docs-full-ko/Screen/SelectStereoDrawBuffer.md) | [`docs/Screen/SelectStereoDrawBuffer.md`](docs/Screen/SelectStereoDrawBuffer.md) | `Screen('SelectStereoDrawBuffer')` |
| [`docs-full-ko/Screen/SetMouseHelper.md`](docs-full-ko/Screen/SetMouseHelper.md) | [`docs/Screen/SetMouseHelper.md`](docs/Screen/SetMouseHelper.md) | `Screen('SetMouseHelper')` |
| [`docs-full-ko/Screen/SetMovieTimeIndex.md`](docs-full-ko/Screen/SetMovieTimeIndex.md) | [`docs/Screen/SetMovieTimeIndex.md`](docs/Screen/SetMovieTimeIndex.md) | `Screen('SetMovieTimeIndex')` |
| [`docs-full-ko/Screen/SetOpenGLTexture.md`](docs-full-ko/Screen/SetOpenGLTexture.md) | [`docs/Screen/SetOpenGLTexture.md`](docs/Screen/SetOpenGLTexture.md) | `Screen('SetOpenGLTexture')` |
| [`docs-full-ko/Screen/SetOpenGLTextureFromMemPointer.md`](docs-full-ko/Screen/SetOpenGLTextureFromMemPointer.md) | [`docs/Screen/SetOpenGLTextureFromMemPointer.md`](docs/Screen/SetOpenGLTextureFromMemPointer.md) | `Screen('SetOpenGLTextureFromMemPointer')` |
| [`docs-full-ko/Screen/SetVideoCaptureParameter.md`](docs-full-ko/Screen/SetVideoCaptureParameter.md) | [`docs/Screen/SetVideoCaptureParameter.md`](docs/Screen/SetVideoCaptureParameter.md) | `Screen('SetVideoCaptureParameter')` |
| [`docs-full-ko/Screen/ShowCursorHelper.md`](docs-full-ko/Screen/ShowCursorHelper.md) | [`docs/Screen/ShowCursorHelper.md`](docs/Screen/ShowCursorHelper.md) | `Screen('ShowCursorHelper')` |
| [`docs-full-ko/Screen/StartVideoCapture.md`](docs-full-ko/Screen/StartVideoCapture.md) | [`docs/Screen/StartVideoCapture.md`](docs/Screen/StartVideoCapture.md) | `Screen('StartVideoCapture')` |
| [`docs-full-ko/Screen/StopVideoCapture.md`](docs-full-ko/Screen/StopVideoCapture.md) | [`docs/Screen/StopVideoCapture.md`](docs/Screen/StopVideoCapture.md) | `Screen('StopVideoCapture')` |
| [`docs-full-ko/Screen/TextBackgroundColor.md`](docs-full-ko/Screen/TextBackgroundColor.md) | [`docs/Screen/TextBackgroundColor.md`](docs/Screen/TextBackgroundColor.md) | `Screen('TextBackgroundColor')` |
| [`docs-full-ko/Screen/TextBounds.md`](docs-full-ko/Screen/TextBounds.md) | [`docs/Screen/TextBounds.md`](docs/Screen/TextBounds.md) | `Screen('TextBounds')` |
| [`docs-full-ko/Screen/TextColor.md`](docs-full-ko/Screen/TextColor.md) | [`docs/Screen/TextColor.md`](docs/Screen/TextColor.md) | `Screen('TextColor')` |
| [`docs-full-ko/Screen/TextFont.md`](docs-full-ko/Screen/TextFont.md) | [`docs/Screen/TextFont.md`](docs/Screen/TextFont.md) | `Screen('TextFont')` |
| [`docs-full-ko/Screen/TextMode.md`](docs-full-ko/Screen/TextMode.md) | [`docs/Screen/TextMode.md`](docs/Screen/TextMode.md) | `Screen('TextMode')` |
| [`docs-full-ko/Screen/TextModes.md`](docs-full-ko/Screen/TextModes.md) | [`docs/Screen/TextModes.md`](docs/Screen/TextModes.md) | `Screen('TextModes')` |
| [`docs-full-ko/Screen/TextSize.md`](docs-full-ko/Screen/TextSize.md) | [`docs/Screen/TextSize.md`](docs/Screen/TextSize.md) | `Screen('TextSize')` |
| [`docs-full-ko/Screen/TextStyle.md`](docs-full-ko/Screen/TextStyle.md) | [`docs/Screen/TextStyle.md`](docs/Screen/TextStyle.md) | `Screen('TextStyle')` |
| [`docs-full-ko/Screen/TextTransform.md`](docs-full-ko/Screen/TextTransform.md) | [`docs/Screen/TextTransform.md`](docs/Screen/TextTransform.md) | `Screen('TextTransform')` |
| [`docs-full-ko/Screen/TransformTexture.md`](docs-full-ko/Screen/TransformTexture.md) | [`docs/Screen/TransformTexture.md`](docs/Screen/TransformTexture.md) | `Screen('TransformTexture')` |
| [`docs-full-ko/Screen/Version.md`](docs-full-ko/Screen/Version.md) | [`docs/Screen/Version.md`](docs/Screen/Version.md) | `Screen('Version')` |
| [`docs-full-ko/Screen/VideoCaptureDevices.md`](docs-full-ko/Screen/VideoCaptureDevices.md) | [`docs/Screen/VideoCaptureDevices.md`](docs/Screen/VideoCaptureDevices.md) | `Screen('VideoCaptureDevices')` |
| [`docs-full-ko/Screen/WaitBlanking.md`](docs-full-ko/Screen/WaitBlanking.md) | [`docs/Screen/WaitBlanking.md`](docs/Screen/WaitBlanking.md) | `Screen('WaitBlanking')` |
| [`docs-full-ko/Screen/WaitUntilAsyncFlipCertain.md`](docs-full-ko/Screen/WaitUntilAsyncFlipCertain.md) | [`docs/Screen/WaitUntilAsyncFlipCertain.md`](docs/Screen/WaitUntilAsyncFlipCertain.md) | `Screen('WaitUntilAsyncFlipCertain')` |
| [`docs-full-ko/Screen/WindowKind.md`](docs-full-ko/Screen/WindowKind.md) | [`docs/Screen/WindowKind.md`](docs/Screen/WindowKind.md) | `Screen('WindowKind')` |
| [`docs-full-ko/Screen/WindowScreenNumber.md`](docs-full-ko/Screen/WindowScreenNumber.md) | [`docs/Screen/WindowScreenNumber.md`](docs/Screen/WindowScreenNumber.md) | `Screen('WindowScreenNumber')` |
| [`docs-full-ko/Screen/WindowSize.md`](docs-full-ko/Screen/WindowSize.md) | [`docs/Screen/WindowSize.md`](docs/Screen/WindowSize.md) | `Screen('WindowSize')` |
| [`docs-full-ko/Screen/Windows.md`](docs-full-ko/Screen/Windows.md) | [`docs/Screen/Windows.md`](docs/Screen/Windows.md) | `Screen('Windows')` |
| [`docs-full-ko/Screen/glLoadIdentity.md`](docs-full-ko/Screen/glLoadIdentity.md) | [`docs/Screen/glLoadIdentity.md`](docs/Screen/glLoadIdentity.md) | `Screen('glLoadIdentity')` |
| [`docs-full-ko/Screen/glPoint.md`](docs-full-ko/Screen/glPoint.md) | [`docs/Screen/glPoint.md`](docs/Screen/glPoint.md) | `Screen('glPoint')` |
| [`docs-full-ko/Screen/glPopMatrix.md`](docs-full-ko/Screen/glPopMatrix.md) | [`docs/Screen/glPopMatrix.md`](docs/Screen/glPopMatrix.md) | `Screen('glPopMatrix')` |
| [`docs-full-ko/Screen/glPushMatrix.md`](docs-full-ko/Screen/glPushMatrix.md) | [`docs/Screen/glPushMatrix.md`](docs/Screen/glPushMatrix.md) | `Screen('glPushMatrix')` |
| [`docs-full-ko/Screen/glRotate.md`](docs-full-ko/Screen/glRotate.md) | [`docs/Screen/glRotate.md`](docs/Screen/glRotate.md) | `Screen('glRotate')` |
| [`docs-full-ko/Screen/glScale.md`](docs-full-ko/Screen/glScale.md) | [`docs/Screen/glScale.md`](docs/Screen/glScale.md) | `Screen('glScale')` |
| [`docs-full-ko/Screen/glTranslate.md`](docs-full-ko/Screen/glTranslate.md) | [`docs/Screen/glTranslate.md`](docs/Screen/glTranslate.md) | `Screen('glTranslate')` |
| [`docs-full-ko/Screen/gluDisk.md`](docs-full-ko/Screen/gluDisk.md) | [`docs/Screen/gluDisk.md`](docs/Screen/gluDisk.md) | `Screen('gluDisk')` |
| [`docs-full-ko/PsychBasic/AssertOpenGL.md`](docs-full-ko/PsychBasic/AssertOpenGL.md) | [`docs/PsychBasic/AssertOpenGL.md`](docs/PsychBasic/AssertOpenGL.md) | `AssertOpenGL` |
| [`docs-full-ko/PsychBasic/Beeper.md`](docs-full-ko/PsychBasic/Beeper.md) | [`docs/PsychBasic/Beeper.md`](docs/PsychBasic/Beeper.md) | `Beeper` |
| [`docs-full-ko/PsychBasic/CharAvail.md`](docs-full-ko/PsychBasic/CharAvail.md) | [`docs/PsychBasic/CharAvail.md`](docs/PsychBasic/CharAvail.md) | `CharAvail` |
| [`docs-full-ko/PsychBasic/DisableKeysForKbCheck.md`](docs-full-ko/PsychBasic/DisableKeysForKbCheck.md) | [`docs/PsychBasic/DisableKeysForKbCheck.md`](docs/PsychBasic/DisableKeysForKbCheck.md) | `DisableKeysForKbCheck` |
| [`docs-full-ko/PsychBasic/DoNothing.md`](docs-full-ko/PsychBasic/DoNothing.md) | [`docs/PsychBasic/DoNothing.md`](docs/PsychBasic/DoNothing.md) | `DoNothing` |
| [`docs-full-ko/PsychBasic/DrawFormattedText.md`](docs-full-ko/PsychBasic/DrawFormattedText.md) | [`docs/PsychBasic/DrawFormattedText.md`](docs/PsychBasic/DrawFormattedText.md) | `DrawFormattedText` |
| [`docs-full-ko/PsychBasic/DrawFormattedText2.md`](docs-full-ko/PsychBasic/DrawFormattedText2.md) | [`docs/PsychBasic/DrawFormattedText2.md`](docs/PsychBasic/DrawFormattedText2.md) | `DrawFormattedText2` |
| [`docs-full-ko/PsychBasic/FlushEvents.md`](docs-full-ko/PsychBasic/FlushEvents.md) | [`docs/PsychBasic/FlushEvents.md`](docs/PsychBasic/FlushEvents.md) | `FlushEvents` |
| [`docs-full-ko/PsychBasic/FontInfo.md`](docs-full-ko/PsychBasic/FontInfo.md) | [`docs/PsychBasic/FontInfo.md`](docs/PsychBasic/FontInfo.md) | `FontInfo` |
| [`docs-full-ko/PsychBasic/Gestalt.md`](docs-full-ko/PsychBasic/Gestalt.md) | [`docs/PsychBasic/Gestalt.md`](docs/PsychBasic/Gestalt.md) | `Gestalt` |
| [`docs-full-ko/PsychBasic/GetBusTicks.md`](docs-full-ko/PsychBasic/GetBusTicks.md) | [`docs/PsychBasic/GetBusTicks.md`](docs/PsychBasic/GetBusTicks.md) | `GetBusTicks` |
| [`docs-full-ko/PsychBasic/GetBusTicksTick.md`](docs-full-ko/PsychBasic/GetBusTicksTick.md) | [`docs/PsychBasic/GetBusTicksTick.md`](docs/PsychBasic/GetBusTicksTick.md) | `GetBusTicksTick` |
| [`docs-full-ko/PsychBasic/GetChar.md`](docs-full-ko/PsychBasic/GetChar.md) | [`docs/PsychBasic/GetChar.md`](docs/PsychBasic/GetChar.md) | `GetChar` |
| [`docs-full-ko/PsychBasic/GetClicks.md`](docs-full-ko/PsychBasic/GetClicks.md) | [`docs/PsychBasic/GetClicks.md`](docs/PsychBasic/GetClicks.md) | `GetClicks` |
| [`docs-full-ko/PsychBasic/GetMouse.md`](docs-full-ko/PsychBasic/GetMouse.md) | [`docs/PsychBasic/GetMouse.md`](docs/PsychBasic/GetMouse.md) | `GetMouse` |
| [`docs-full-ko/PsychBasic/GetMouseWheel.md`](docs-full-ko/PsychBasic/GetMouseWheel.md) | [`docs/PsychBasic/GetMouseWheel.md`](docs/PsychBasic/GetMouseWheel.md) | `GetMouseWheel` |
| [`docs-full-ko/PsychBasic/GetPID.md`](docs-full-ko/PsychBasic/GetPID.md) | [`docs/PsychBasic/GetPID.md`](docs/PsychBasic/GetPID.md) | `GetPID` |
| [`docs-full-ko/PsychBasic/GetSecs.md`](docs-full-ko/PsychBasic/GetSecs.md) | [`docs/PsychBasic/GetSecs.md`](docs/PsychBasic/GetSecs.md) | `GetSecs` |
| [`docs-full-ko/PsychBasic/GetSecsTick.md`](docs-full-ko/PsychBasic/GetSecsTick.md) | [`docs/PsychBasic/GetSecsTick.md`](docs/PsychBasic/GetSecsTick.md) | `GetSecsTick` |
| [`docs-full-ko/PsychBasic/GetTicks.md`](docs-full-ko/PsychBasic/GetTicks.md) | [`docs/PsychBasic/GetTicks.md`](docs/PsychBasic/GetTicks.md) | `GetTicks` |
| [`docs-full-ko/PsychBasic/GetTicksTick.md`](docs-full-ko/PsychBasic/GetTicksTick.md) | [`docs/PsychBasic/GetTicksTick.md`](docs/PsychBasic/GetTicksTick.md) | `GetTicksTick` |
| [`docs-full-ko/PsychBasic/HideCursor.md`](docs-full-ko/PsychBasic/HideCursor.md) | [`docs/PsychBasic/HideCursor.md`](docs/PsychBasic/HideCursor.md) | `HideCursor` |
| [`docs-full-ko/PsychBasic/KbCheck.md`](docs-full-ko/PsychBasic/KbCheck.md) | [`docs/PsychBasic/KbCheck.md`](docs/PsychBasic/KbCheck.md) | `KbCheck` |
| [`docs-full-ko/PsychBasic/KbEventAvail.md`](docs-full-ko/PsychBasic/KbEventAvail.md) | [`docs/PsychBasic/KbEventAvail.md`](docs/PsychBasic/KbEventAvail.md) | `KbEventAvail` |
| [`docs-full-ko/PsychBasic/KbEventFlush.md`](docs-full-ko/PsychBasic/KbEventFlush.md) | [`docs/PsychBasic/KbEventFlush.md`](docs/PsychBasic/KbEventFlush.md) | `KbEventFlush` |
| [`docs-full-ko/PsychBasic/KbEventGet.md`](docs-full-ko/PsychBasic/KbEventGet.md) | [`docs/PsychBasic/KbEventGet.md`](docs/PsychBasic/KbEventGet.md) | `KbEventGet` |
| [`docs-full-ko/PsychBasic/KbKeysAction.md`](docs-full-ko/PsychBasic/KbKeysAction.md) | [`docs/PsychBasic/KbKeysAction.md`](docs/PsychBasic/KbKeysAction.md) | `KbKeysAction` |
| [`docs-full-ko/PsychBasic/KbName.md`](docs-full-ko/PsychBasic/KbName.md) | [`docs/PsychBasic/KbName.md`](docs/PsychBasic/KbName.md) | `KbName` |
| [`docs-full-ko/PsychBasic/KbPressWait.md`](docs-full-ko/PsychBasic/KbPressWait.md) | [`docs/PsychBasic/KbPressWait.md`](docs/PsychBasic/KbPressWait.md) | `KbPressWait` |
| [`docs-full-ko/PsychBasic/KbQueueCheck.md`](docs-full-ko/PsychBasic/KbQueueCheck.md) | [`docs/PsychBasic/KbQueueCheck.md`](docs/PsychBasic/KbQueueCheck.md) | `KbQueueCheck` |
| [`docs-full-ko/PsychBasic/KbQueueCreate.md`](docs-full-ko/PsychBasic/KbQueueCreate.md) | [`docs/PsychBasic/KbQueueCreate.md`](docs/PsychBasic/KbQueueCreate.md) | `KbQueueCreate` |
| [`docs-full-ko/PsychBasic/KbQueueFlush.md`](docs-full-ko/PsychBasic/KbQueueFlush.md) | [`docs/PsychBasic/KbQueueFlush.md`](docs/PsychBasic/KbQueueFlush.md) | `KbQueueFlush` |
| [`docs-full-ko/PsychBasic/KbQueueRelease.md`](docs-full-ko/PsychBasic/KbQueueRelease.md) | [`docs/PsychBasic/KbQueueRelease.md`](docs/PsychBasic/KbQueueRelease.md) | `KbQueueRelease` |
| [`docs-full-ko/PsychBasic/KbQueueStart.md`](docs-full-ko/PsychBasic/KbQueueStart.md) | [`docs/PsychBasic/KbQueueStart.md`](docs/PsychBasic/KbQueueStart.md) | `KbQueueStart` |
| [`docs-full-ko/PsychBasic/KbQueueStop.md`](docs-full-ko/PsychBasic/KbQueueStop.md) | [`docs/PsychBasic/KbQueueStop.md`](docs/PsychBasic/KbQueueStop.md) | `KbQueueStop` |
| [`docs-full-ko/PsychBasic/KbQueueWait.md`](docs-full-ko/PsychBasic/KbQueueWait.md) | [`docs/PsychBasic/KbQueueWait.md`](docs/PsychBasic/KbQueueWait.md) | `KbQueueWait` |
| [`docs-full-ko/PsychBasic/KbReleaseWait.md`](docs-full-ko/PsychBasic/KbReleaseWait.md) | [`docs/PsychBasic/KbReleaseWait.md`](docs/PsychBasic/KbReleaseWait.md) | `KbReleaseWait` |
| [`docs-full-ko/PsychBasic/KbStrokeWait.md`](docs-full-ko/PsychBasic/KbStrokeWait.md) | [`docs/PsychBasic/KbStrokeWait.md`](docs/PsychBasic/KbStrokeWait.md) | `KbStrokeWait` |
| [`docs-full-ko/PsychBasic/KbTriggerWait.md`](docs-full-ko/PsychBasic/KbTriggerWait.md) | [`docs/PsychBasic/KbTriggerWait.md`](docs/PsychBasic/KbTriggerWait.md) | `KbTriggerWait` |
| [`docs-full-ko/PsychBasic/KbWait.md`](docs-full-ko/PsychBasic/KbWait.md) | [`docs/PsychBasic/KbWait.md`](docs/PsychBasic/KbWait.md) | `KbWait` |
| [`docs-full-ko/PsychBasic/ListenChar.md`](docs-full-ko/PsychBasic/ListenChar.md) | [`docs/PsychBasic/ListenChar.md`](docs/PsychBasic/ListenChar.md) | `ListenChar` |
| [`docs-full-ko/PsychBasic/MachAbsoluteTimeClockFrequency.md`](docs-full-ko/PsychBasic/MachAbsoluteTimeClockFrequency.md) | [`docs/PsychBasic/MachAbsoluteTimeClockFrequency.md`](docs/PsychBasic/MachAbsoluteTimeClockFrequency.md) | `MachAbsoluteTimeClockFrequency` |
| [`docs-full-ko/PsychBasic/MaxPriority.md`](docs-full-ko/PsychBasic/MaxPriority.md) | [`docs/PsychBasic/MaxPriority.md`](docs/PsychBasic/MaxPriority.md) | `MaxPriority` |
| [`docs-full-ko/PsychBasic/PredictVisualOnsetForTime.md`](docs-full-ko/PsychBasic/PredictVisualOnsetForTime.md) | [`docs/PsychBasic/PredictVisualOnsetForTime.md`](docs/PsychBasic/PredictVisualOnsetForTime.md) | `PredictVisualOnsetForTime` |
| [`docs-full-ko/PsychBasic/Priority.md`](docs-full-ko/PsychBasic/Priority.md) | [`docs/PsychBasic/Priority.md`](docs/PsychBasic/Priority.md) | `Priority` |
| [`docs-full-ko/PsychBasic/PsychCV.md`](docs-full-ko/PsychBasic/PsychCV.md) | [`docs/PsychBasic/PsychCV.md`](docs/PsychBasic/PsychCV.md) | `PsychCV` |
| [`docs-full-ko/PsychBasic/PsychComputeSHA.md`](docs-full-ko/PsychBasic/PsychComputeSHA.md) | [`docs/PsychBasic/PsychComputeSHA.md`](docs/PsychBasic/PsychComputeSHA.md) | `PsychComputeSHA` |
| [`docs-full-ko/PsychBasic/PsychDrawSprites2D.md`](docs-full-ko/PsychBasic/PsychDrawSprites2D.md) | [`docs/PsychBasic/PsychDrawSprites2D.md`](docs/PsychBasic/PsychDrawSprites2D.md) | `PsychDrawSprites2D` |
| [`docs-full-ko/PsychBasic/PsychTweak.md`](docs-full-ko/PsychBasic/PsychTweak.md) | [`docs/PsychBasic/PsychTweak.md`](docs/PsychBasic/PsychTweak.md) | `PsychTweak` |
| [`docs-full-ko/PsychBasic/PsychWatchDog.md`](docs-full-ko/PsychBasic/PsychWatchDog.md) | [`docs/PsychBasic/PsychWatchDog.md`](docs/PsychBasic/PsychWatchDog.md) | `PsychWatchDog` |
| [`docs-full-ko/PsychBasic/PsychtoolboxDate.md`](docs-full-ko/PsychBasic/PsychtoolboxDate.md) | [`docs/PsychBasic/PsychtoolboxDate.md`](docs/PsychBasic/PsychtoolboxDate.md) | `PsychtoolboxDate` |
| [`docs-full-ko/PsychBasic/PsychtoolboxVersion.md`](docs-full-ko/PsychBasic/PsychtoolboxVersion.md) | [`docs/PsychBasic/PsychtoolboxVersion.md`](docs/PsychBasic/PsychtoolboxVersion.md) | `PsychtoolboxVersion` |
| [`docs-full-ko/PsychBasic/RemapMouse.md`](docs-full-ko/PsychBasic/RemapMouse.md) | [`docs/PsychBasic/RemapMouse.md`](docs/PsychBasic/RemapMouse.md) | `RemapMouse` |
| [`docs-full-ko/PsychBasic/RestrictKeysForKbCheck.md`](docs-full-ko/PsychBasic/RestrictKeysForKbCheck.md) | [`docs/PsychBasic/RestrictKeysForKbCheck.md`](docs/PsychBasic/RestrictKeysForKbCheck.md) | `RestrictKeysForKbCheck` |
| [`docs-full-ko/PsychBasic/Rush.md`](docs-full-ko/PsychBasic/Rush.md) | [`docs/PsychBasic/Rush.md`](docs/PsychBasic/Rush.md) | `Rush` |
| [`docs-full-ko/PsychBasic/SetMouse.md`](docs-full-ko/PsychBasic/SetMouse.md) | [`docs/PsychBasic/SetMouse.md`](docs/PsychBasic/SetMouse.md) | `SetMouse` |
| [`docs-full-ko/PsychBasic/ShowCursor.md`](docs-full-ko/PsychBasic/ShowCursor.md) | [`docs/PsychBasic/ShowCursor.md`](docs/PsychBasic/ShowCursor.md) | `ShowCursor` |
| [`docs-full-ko/PsychBasic/Snd.md`](docs-full-ko/PsychBasic/Snd.md) | [`docs/PsychBasic/Snd.md`](docs/PsychBasic/Snd.md) | `Snd` |
| [`docs-full-ko/PsychBasic/TouchEventAvail.md`](docs-full-ko/PsychBasic/TouchEventAvail.md) | [`docs/PsychBasic/TouchEventAvail.md`](docs/PsychBasic/TouchEventAvail.md) | `TouchEventAvail` |
| [`docs-full-ko/PsychBasic/TouchEventFlush.md`](docs-full-ko/PsychBasic/TouchEventFlush.md) | [`docs/PsychBasic/TouchEventFlush.md`](docs/PsychBasic/TouchEventFlush.md) | `TouchEventFlush` |
| [`docs-full-ko/PsychBasic/TouchEventGet.md`](docs-full-ko/PsychBasic/TouchEventGet.md) | [`docs/PsychBasic/TouchEventGet.md`](docs/PsychBasic/TouchEventGet.md) | `TouchEventGet` |
| [`docs-full-ko/PsychBasic/TouchQueueCreate.md`](docs-full-ko/PsychBasic/TouchQueueCreate.md) | [`docs/PsychBasic/TouchQueueCreate.md`](docs/PsychBasic/TouchQueueCreate.md) | `TouchQueueCreate` |
| [`docs-full-ko/PsychBasic/TouchQueueRelease.md`](docs-full-ko/PsychBasic/TouchQueueRelease.md) | [`docs/PsychBasic/TouchQueueRelease.md`](docs/PsychBasic/TouchQueueRelease.md) | `TouchQueueRelease` |
| [`docs-full-ko/PsychBasic/TouchQueueStart.md`](docs-full-ko/PsychBasic/TouchQueueStart.md) | [`docs/PsychBasic/TouchQueueStart.md`](docs/PsychBasic/TouchQueueStart.md) | `TouchQueueStart` |
| [`docs-full-ko/PsychBasic/TouchQueueStop.md`](docs-full-ko/PsychBasic/TouchQueueStop.md) | [`docs/PsychBasic/TouchQueueStop.md`](docs/PsychBasic/TouchQueueStop.md) | `TouchQueueStop` |
| [`docs-full-ko/PsychBasic/VideoRefreshFromMeasurement.md`](docs-full-ko/PsychBasic/VideoRefreshFromMeasurement.md) | [`docs/PsychBasic/VideoRefreshFromMeasurement.md`](docs/PsychBasic/VideoRefreshFromMeasurement.md) | `VideoRefreshFromMeasurement` |
| [`docs-full-ko/PsychBasic/WaitSecs.md`](docs-full-ko/PsychBasic/WaitSecs.md) | [`docs/PsychBasic/WaitSecs.md`](docs/PsychBasic/WaitSecs.md) | `WaitSecs` |
| [`docs-full-ko/PsychBasic/WaitTicks.md`](docs-full-ko/PsychBasic/WaitTicks.md) | [`docs/PsychBasic/WaitTicks.md`](docs/PsychBasic/WaitTicks.md) | `WaitTicks` |
| [`docs-full-ko/PsychBasic/psychassert.md`](docs-full-ko/PsychBasic/psychassert.md) | [`docs/PsychBasic/psychassert.md`](docs/PsychBasic/psychassert.md) | `psychassert` |
| [`docs-full-ko/PsychBasic/psychlasterror.md`](docs-full-ko/PsychBasic/psychlasterror.md) | [`docs/PsychBasic/psychlasterror.md`](docs/PsychBasic/psychlasterror.md) | `psychlasterror` |
| [`docs-full-ko/PsychBasic/psychrethrow.md`](docs-full-ko/PsychBasic/psychrethrow.md) | [`docs/PsychBasic/psychrethrow.md`](docs/PsychBasic/psychrethrow.md) | `psychrethrow` |
| [`docs-full-ko/PsychRects/AdjoinRect.md`](docs-full-ko/PsychRects/AdjoinRect.md) | [`docs/PsychRects/AdjoinRect.md`](docs/PsychRects/AdjoinRect.md) | `AdjoinRect` |
| [`docs-full-ko/PsychRects/AlignRect.md`](docs-full-ko/PsychRects/AlignRect.md) | [`docs/PsychRects/AlignRect.md`](docs/PsychRects/AlignRect.md) | `AlignRect` |
| [`docs-full-ko/PsychRects/ArrangeRects.md`](docs-full-ko/PsychRects/ArrangeRects.md) | [`docs/PsychRects/ArrangeRects.md`](docs/PsychRects/ArrangeRects.md) | `ArrangeRects` |
| [`docs-full-ko/PsychRects/CenterRect.md`](docs-full-ko/PsychRects/CenterRect.md) | [`docs/PsychRects/CenterRect.md`](docs/PsychRects/CenterRect.md) | `CenterRect` |
| [`docs-full-ko/PsychRects/CenterRectArrayOnPoint.md`](docs-full-ko/PsychRects/CenterRectArrayOnPoint.md) | [`docs/PsychRects/CenterRectArrayOnPoint.md`](docs/PsychRects/CenterRectArrayOnPoint.md) | `CenterRectArrayOnPoint` |
| [`docs-full-ko/PsychRects/CenterRectOnPoint.md`](docs-full-ko/PsychRects/CenterRectOnPoint.md) | [`docs/PsychRects/CenterRectOnPoint.md`](docs/PsychRects/CenterRectOnPoint.md) | `CenterRectOnPoint` |
| [`docs-full-ko/PsychRects/CenterRectOnPointd.md`](docs-full-ko/PsychRects/CenterRectOnPointd.md) | [`docs/PsychRects/CenterRectOnPointd.md`](docs/PsychRects/CenterRectOnPointd.md) | `CenterRectOnPointd` |
| [`docs-full-ko/PsychRects/ClipRect.md`](docs-full-ko/PsychRects/ClipRect.md) | [`docs/PsychRects/ClipRect.md`](docs/PsychRects/ClipRect.md) | `ClipRect` |
| [`docs-full-ko/PsychRects/GrowRect.md`](docs-full-ko/PsychRects/GrowRect.md) | [`docs/PsychRects/GrowRect.md`](docs/PsychRects/GrowRect.md) | `GrowRect` |
| [`docs-full-ko/PsychRects/InsetRect.md`](docs-full-ko/PsychRects/InsetRect.md) | [`docs/PsychRects/InsetRect.md`](docs/PsychRects/InsetRect.md) | `InsetRect` |
| [`docs-full-ko/PsychRects/IsEmptyRect.md`](docs-full-ko/PsychRects/IsEmptyRect.md) | [`docs/PsychRects/IsEmptyRect.md`](docs/PsychRects/IsEmptyRect.md) | `IsEmptyRect` |
| [`docs-full-ko/PsychRects/IsInRect.md`](docs-full-ko/PsychRects/IsInRect.md) | [`docs/PsychRects/IsInRect.md`](docs/PsychRects/IsInRect.md) | `IsInRect` |
| [`docs-full-ko/PsychRects/OffsetRect.md`](docs-full-ko/PsychRects/OffsetRect.md) | [`docs/PsychRects/OffsetRect.md`](docs/PsychRects/OffsetRect.md) | `OffsetRect` |
| [`docs-full-ko/PsychRects/RectBottom.md`](docs-full-ko/PsychRects/RectBottom.md) | [`docs/PsychRects/RectBottom.md`](docs/PsychRects/RectBottom.md) | `RectBottom` |
| [`docs-full-ko/PsychRects/RectCenter.md`](docs-full-ko/PsychRects/RectCenter.md) | [`docs/PsychRects/RectCenter.md`](docs/PsychRects/RectCenter.md) | `RectCenter` |
| [`docs-full-ko/PsychRects/RectCenterd.md`](docs-full-ko/PsychRects/RectCenterd.md) | [`docs/PsychRects/RectCenterd.md`](docs/PsychRects/RectCenterd.md) | `RectCenterd` |
| [`docs-full-ko/PsychRects/RectHeight.md`](docs-full-ko/PsychRects/RectHeight.md) | [`docs/PsychRects/RectHeight.md`](docs/PsychRects/RectHeight.md) | `RectHeight` |
| [`docs-full-ko/PsychRects/RectLeft.md`](docs-full-ko/PsychRects/RectLeft.md) | [`docs/PsychRects/RectLeft.md`](docs/PsychRects/RectLeft.md) | `RectLeft` |
| [`docs-full-ko/PsychRects/RectOfMatrix.md`](docs-full-ko/PsychRects/RectOfMatrix.md) | [`docs/PsychRects/RectOfMatrix.md`](docs/PsychRects/RectOfMatrix.md) | `RectOfMatrix` |
| [`docs-full-ko/PsychRects/RectRight.md`](docs-full-ko/PsychRects/RectRight.md) | [`docs/PsychRects/RectRight.md`](docs/PsychRects/RectRight.md) | `RectRight` |
| [`docs-full-ko/PsychRects/RectSize.md`](docs-full-ko/PsychRects/RectSize.md) | [`docs/PsychRects/RectSize.md`](docs/PsychRects/RectSize.md) | `RectSize` |
| [`docs-full-ko/PsychRects/RectTop.md`](docs-full-ko/PsychRects/RectTop.md) | [`docs/PsychRects/RectTop.md`](docs/PsychRects/RectTop.md) | `RectTop` |
| [`docs-full-ko/PsychRects/RectWidth.md`](docs-full-ko/PsychRects/RectWidth.md) | [`docs/PsychRects/RectWidth.md`](docs/PsychRects/RectWidth.md) | `RectWidth` |
| [`docs-full-ko/PsychRects/ScaleRect.md`](docs-full-ko/PsychRects/ScaleRect.md) | [`docs/PsychRects/ScaleRect.md`](docs/PsychRects/ScaleRect.md) | `ScaleRect` |
| [`docs-full-ko/PsychRects/SetRect.md`](docs-full-ko/PsychRects/SetRect.md) | [`docs/PsychRects/SetRect.md`](docs/PsychRects/SetRect.md) | `SetRect` |
| [`docs-full-ko/PsychRects/SizeOfRect.md`](docs-full-ko/PsychRects/SizeOfRect.md) | [`docs/PsychRects/SizeOfRect.md`](docs/PsychRects/SizeOfRect.md) | `SizeOfRect` |
| [`docs-full-ko/PsychRects/UnionRect.md`](docs-full-ko/PsychRects/UnionRect.md) | [`docs/PsychRects/UnionRect.md`](docs/PsychRects/UnionRect.md) | `UnionRect` |
| [`docs-full-ko/PsychProbability/BalanceFactors.md`](docs-full-ko/PsychProbability/BalanceFactors.md) | [`docs/PsychProbability/BalanceFactors.md`](docs/PsychProbability/BalanceFactors.md) | `BalanceFactors` |
| [`docs-full-ko/PsychProbability/BalanceTrials.md`](docs-full-ko/PsychProbability/BalanceTrials.md) | [`docs/PsychProbability/BalanceTrials.md`](docs/PsychProbability/BalanceTrials.md) | `BalanceTrials` |
| [`docs-full-ko/PsychProbability/BuildMarkovK.md`](docs-full-ko/PsychProbability/BuildMarkovK.md) | [`docs/PsychProbability/BuildMarkovK.md`](docs/PsychProbability/BuildMarkovK.md) | `BuildMarkovK` |
| [`docs-full-ko/PsychProbability/ChiSqrCumulative.md`](docs-full-ko/PsychProbability/ChiSqrCumulative.md) | [`docs/PsychProbability/ChiSqrCumulative.md`](docs/PsychProbability/ChiSqrCumulative.md) | `ChiSqrCumulative` |
| [`docs-full-ko/PsychProbability/ChiSquarePDF.md`](docs-full-ko/PsychProbability/ChiSquarePDF.md) | [`docs/PsychProbability/ChiSquarePDF.md`](docs/PsychProbability/ChiSquarePDF.md) | `ChiSquarePDF` |
| [`docs-full-ko/PsychProbability/ChooseKFromN.md`](docs-full-ko/PsychProbability/ChooseKFromN.md) | [`docs/PsychProbability/ChooseKFromN.md`](docs/PsychProbability/ChooseKFromN.md) | `ChooseKFromN` |
| [`docs-full-ko/PsychProbability/ClockRandSeed.md`](docs-full-ko/PsychProbability/ClockRandSeed.md) | [`docs/PsychProbability/ClockRandSeed.md`](docs/PsychProbability/ClockRandSeed.md) | `ClockRandSeed` |
| [`docs-full-ko/PsychProbability/CoinFlip.md`](docs-full-ko/PsychProbability/CoinFlip.md) | [`docs/PsychProbability/CoinFlip.md`](docs/PsychProbability/CoinFlip.md) | `CoinFlip` |
| [`docs-full-ko/PsychProbability/CoinFlipPDF.md`](docs-full-ko/PsychProbability/CoinFlipPDF.md) | [`docs/PsychProbability/CoinFlipPDF.md`](docs/PsychProbability/CoinFlipPDF.md) | `CoinFlipPDF` |
| [`docs-full-ko/PsychProbability/ColMean.md`](docs-full-ko/PsychProbability/ColMean.md) | [`docs/PsychProbability/ColMean.md`](docs/PsychProbability/ColMean.md) | `ColMean` |
| [`docs-full-ko/PsychProbability/ColStd.md`](docs-full-ko/PsychProbability/ColStd.md) | [`docs/PsychProbability/ColStd.md`](docs/PsychProbability/ColStd.md) | `ColStd` |
| [`docs-full-ko/PsychProbability/CombVec.md`](docs-full-ko/PsychProbability/CombVec.md) | [`docs/PsychProbability/CombVec.md`](docs/PsychProbability/CombVec.md) | `CombVec` |
| [`docs-full-ko/PsychProbability/CovToCorr.md`](docs-full-ko/PsychProbability/CovToCorr.md) | [`docs/PsychProbability/CovToCorr.md`](docs/PsychProbability/CovToCorr.md) | `CovToCorr` |
| [`docs-full-ko/PsychProbability/FindNeighborCorr.md`](docs-full-ko/PsychProbability/FindNeighborCorr.md) | [`docs/PsychProbability/FindNeighborCorr.md`](docs/PsychProbability/FindNeighborCorr.md) | `FindNeighborCorr` |
| [`docs-full-ko/PsychProbability/MultiNormalDraw.md`](docs-full-ko/PsychProbability/MultiNormalDraw.md) | [`docs/PsychProbability/MultiNormalDraw.md`](docs/PsychProbability/MultiNormalDraw.md) | `MultiNormalDraw` |
| [`docs-full-ko/PsychProbability/MultiNormalPDF.md`](docs-full-ko/PsychProbability/MultiNormalPDF.md) | [`docs/PsychProbability/MultiNormalPDF.md`](docs/PsychProbability/MultiNormalPDF.md) | `MultiNormalPDF` |
| [`docs-full-ko/PsychProbability/NRandPerm.md`](docs-full-ko/PsychProbability/NRandPerm.md) | [`docs/PsychProbability/NRandPerm.md`](docs/PsychProbability/NRandPerm.md) | `NRandPerm` |
| [`docs-full-ko/PsychProbability/NormalCumulative.md`](docs-full-ko/PsychProbability/NormalCumulative.md) | [`docs/PsychProbability/NormalCumulative.md`](docs/PsychProbability/NormalCumulative.md) | `NormalCumulative` |
| [`docs-full-ko/PsychProbability/NormalDraw.md`](docs-full-ko/PsychProbability/NormalDraw.md) | [`docs/PsychProbability/NormalDraw.md`](docs/PsychProbability/NormalDraw.md) | `NormalDraw` |
| [`docs-full-ko/PsychProbability/NormalPDF.md`](docs-full-ko/PsychProbability/NormalPDF.md) | [`docs/PsychProbability/NormalPDF.md`](docs/PsychProbability/NormalPDF.md) | `NormalPDF` |
| [`docs-full-ko/PsychProbability/NormalProb.md`](docs-full-ko/PsychProbability/NormalProb.md) | [`docs/PsychProbability/NormalProb.md`](docs/PsychProbability/NormalProb.md) | `NormalProb` |
| [`docs-full-ko/PsychProbability/RandDim.md`](docs-full-ko/PsychProbability/RandDim.md) | [`docs/PsychProbability/RandDim.md`](docs/PsychProbability/RandDim.md) | `RandDim` |
| [`docs-full-ko/PsychProbability/RandLim.md`](docs-full-ko/PsychProbability/RandLim.md) | [`docs/PsychProbability/RandLim.md`](docs/PsychProbability/RandLim.md) | `RandLim` |
| [`docs-full-ko/PsychProbability/RandSel.md`](docs-full-ko/PsychProbability/RandSel.md) | [`docs/PsychProbability/RandSel.md`](docs/PsychProbability/RandSel.md) | `RandSel` |
| [`docs-full-ko/PsychProbability/Randi.md`](docs-full-ko/PsychProbability/Randi.md) | [`docs/PsychProbability/Randi.md`](docs/PsychProbability/Randi.md) | `Randi` |
| [`docs-full-ko/PsychProbability/Ranint.md`](docs-full-ko/PsychProbability/Ranint.md) | [`docs/PsychProbability/Ranint.md`](docs/PsychProbability/Ranint.md) | `Ranint` |
| [`docs-full-ko/PsychProbability/Sample.md`](docs-full-ko/PsychProbability/Sample.md) | [`docs/PsychProbability/Sample.md`](docs/PsychProbability/Sample.md) | `Sample` |
| [`docs-full-ko/PsychProbability/Shuffle.md`](docs-full-ko/PsychProbability/Shuffle.md) | [`docs/PsychProbability/Shuffle.md`](docs/PsychProbability/Shuffle.md) | `Shuffle` |
| [`docs-full-ko/PsychProbability/URandSel.md`](docs-full-ko/PsychProbability/URandSel.md) | [`docs/PsychProbability/URandSel.md`](docs/PsychProbability/URandSel.md) | `URandSel` |
| [`docs-full-ko/PsychProbability/UniqueAndN.md`](docs-full-ko/PsychProbability/UniqueAndN.md) | [`docs/PsychProbability/UniqueAndN.md`](docs/PsychProbability/UniqueAndN.md) | `UniqueAndN` |
| [`docs-full-ko/PsychProbability/UniqueNoSorting.md`](docs-full-ko/PsychProbability/UniqueNoSorting.md) | [`docs/PsychProbability/UniqueNoSorting.md`](docs/PsychProbability/UniqueNoSorting.md) | `UniqueNoSorting` |
| [`docs-full-ko/PsychOneliners/BlackIndex.md`](docs-full-ko/PsychOneliners/BlackIndex.md) | [`docs/PsychOneliners/BlackIndex.md`](docs/PsychOneliners/BlackIndex.md) | `BlackIndex` |
| [`docs-full-ko/PsychOneliners/GetEchoNumber.md`](docs-full-ko/PsychOneliners/GetEchoNumber.md) | [`docs/PsychOneliners/GetEchoNumber.md`](docs/PsychOneliners/GetEchoNumber.md) | `GetEchoNumber` |
| [`docs-full-ko/PsychOneliners/GetEchoString.md`](docs-full-ko/PsychOneliners/GetEchoString.md) | [`docs/PsychOneliners/GetEchoString.md`](docs/PsychOneliners/GetEchoString.md) | `GetEchoString` |
| [`docs-full-ko/PsychOneliners/GrayIndex.md`](docs-full-ko/PsychOneliners/GrayIndex.md) | [`docs/PsychOneliners/GrayIndex.md`](docs/PsychOneliners/GrayIndex.md) | `GrayIndex` |
| [`docs-full-ko/PsychOneliners/IsLinux.md`](docs-full-ko/PsychOneliners/IsLinux.md) | [`docs/PsychOneliners/IsLinux.md`](docs/PsychOneliners/IsLinux.md) | `IsLinux` |
| [`docs-full-ko/PsychOneliners/IsOSX.md`](docs-full-ko/PsychOneliners/IsOSX.md) | [`docs/PsychOneliners/IsOSX.md`](docs/PsychOneliners/IsOSX.md) | `IsOSX` |
| [`docs-full-ko/PsychOneliners/IsOctave.md`](docs-full-ko/PsychOneliners/IsOctave.md) | [`docs/PsychOneliners/IsOctave.md`](docs/PsychOneliners/IsOctave.md) | `IsOctave` |
| [`docs-full-ko/PsychOneliners/IsWin.md`](docs-full-ko/PsychOneliners/IsWin.md) | [`docs/PsychOneliners/IsWin.md`](docs/PsychOneliners/IsWin.md) | `IsWin` |
| [`docs-full-ko/PsychOneliners/MakeBeep.md`](docs-full-ko/PsychOneliners/MakeBeep.md) | [`docs/PsychOneliners/MakeBeep.md`](docs/PsychOneliners/MakeBeep.md) | `MakeBeep` |
| [`docs-full-ko/PsychOneliners/NameFrequency.md`](docs-full-ko/PsychOneliners/NameFrequency.md) | [`docs/PsychOneliners/NameFrequency.md`](docs/PsychOneliners/NameFrequency.md) | `NameFrequency` |
| [`docs-full-ko/PsychOneliners/PsychDebugWindowConfiguration.md`](docs-full-ko/PsychOneliners/PsychDebugWindowConfiguration.md) | [`docs/PsychOneliners/PsychDebugWindowConfiguration.md`](docs/PsychOneliners/PsychDebugWindowConfiguration.md) | `PsychDebugWindowConfiguration` |
| [`docs-full-ko/PsychOneliners/PsychDefaultSetup.md`](docs-full-ko/PsychOneliners/PsychDefaultSetup.md) | [`docs/PsychOneliners/PsychDefaultSetup.md`](docs/PsychOneliners/PsychDefaultSetup.md) | `PsychDefaultSetup` |
| [`docs-full-ko/PsychOneliners/PsychtoolboxRoot.md`](docs-full-ko/PsychOneliners/PsychtoolboxRoot.md) | [`docs/PsychOneliners/PsychtoolboxRoot.md`](docs/PsychOneliners/PsychtoolboxRoot.md) | `PsychtoolboxRoot` |
| [`docs-full-ko/PsychOneliners/WhiteIndex.md`](docs-full-ko/PsychOneliners/WhiteIndex.md) | [`docs/PsychOneliners/WhiteIndex.md`](docs/PsychOneliners/WhiteIndex.md) | `WhiteIndex` |
| [`docs-full-ko/PsychOneliners/WrapString.md`](docs-full-ko/PsychOneliners/WrapString.md) | [`docs/PsychOneliners/WrapString.md`](docs/PsychOneliners/WrapString.md) | `WrapString` |
| [`docs-full-ko/PsychOneliners/sca.md`](docs-full-ko/PsychOneliners/sca.md) | [`docs/PsychOneliners/sca.md`](docs/PsychOneliners/sca.md) | `sca` |
| [`docs-full-ko/PsychAlphaBlending/AlphaBlend.md`](docs-full-ko/PsychAlphaBlending/AlphaBlend.md) | [`docs/PsychAlphaBlending/AlphaBlend.md`](docs/PsychAlphaBlending/AlphaBlend.md) | `AlphaBlend` |
| [`docs-full-ko/PsychAlphaBlending/AlphaDestinationTerm.md`](docs-full-ko/PsychAlphaBlending/AlphaDestinationTerm.md) | [`docs/PsychAlphaBlending/AlphaDestinationTerm.md`](docs/PsychAlphaBlending/AlphaDestinationTerm.md) | `AlphaDestinationTerm` |
| [`docs-full-ko/PsychAlphaBlending/AlphaSourceTerm.md`](docs-full-ko/PsychAlphaBlending/AlphaSourceTerm.md) | [`docs/PsychAlphaBlending/AlphaSourceTerm.md`](docs/PsychAlphaBlending/AlphaSourceTerm.md) | `AlphaSourceTerm` |
| [`docs-full-ko/PsychAlphaBlending/AlphaSum.md`](docs-full-ko/PsychAlphaBlending/AlphaSum.md) | [`docs/PsychAlphaBlending/AlphaSum.md`](docs/PsychAlphaBlending/AlphaSum.md) | `AlphaSum` |
| [`docs-full-ko/PsychAlphaBlending/AlphaTimes.md`](docs-full-ko/PsychAlphaBlending/AlphaTimes.md) | [`docs/PsychAlphaBlending/AlphaTimes.md`](docs/PsychAlphaBlending/AlphaTimes.md) | `AlphaTimes` |
| [`docs-full-ko/PsychAlphaBlending/MaskImageIn.md`](docs-full-ko/PsychAlphaBlending/MaskImageIn.md) | [`docs/PsychAlphaBlending/MaskImageIn.md`](docs/PsychAlphaBlending/MaskImageIn.md) | `MaskImageIn` |
| [`docs-full-ko/PsychAlphaBlending/MaskImageOut.md`](docs-full-ko/PsychAlphaBlending/MaskImageOut.md) | [`docs/PsychAlphaBlending/MaskImageOut.md`](docs/PsychAlphaBlending/MaskImageOut.md) | `MaskImageOut` |
| [`docs-full-ko/PsychAlphaBlending/SetDestinationAlpha.md`](docs-full-ko/PsychAlphaBlending/SetDestinationAlpha.md) | [`docs/PsychAlphaBlending/SetDestinationAlpha.md`](docs/PsychAlphaBlending/SetDestinationAlpha.md) | `SetDestinationAlpha` |
| [`docs-full-ko/PsychAlphaBlending/SetImageAlpha.md`](docs-full-ko/PsychAlphaBlending/SetImageAlpha.md) | [`docs/PsychAlphaBlending/SetImageAlpha.md`](docs/PsychAlphaBlending/SetImageAlpha.md) | `SetImageAlpha` |
| [`docs-full-ko/PsychAlphaBlending/SetSourceAlpha.md`](docs-full-ko/PsychAlphaBlending/SetSourceAlpha.md) | [`docs/PsychAlphaBlending/SetSourceAlpha.md`](docs/PsychAlphaBlending/SetSourceAlpha.md) | `SetSourceAlpha` |
| [`docs-full-ko/Quest/QuestBetaAnalysis.md`](docs-full-ko/Quest/QuestBetaAnalysis.md) | [`docs/Quest/QuestBetaAnalysis.md`](docs/Quest/QuestBetaAnalysis.md) | `QuestBetaAnalysis` |
| [`docs-full-ko/Quest/QuestCreate.md`](docs-full-ko/Quest/QuestCreate.md) | [`docs/Quest/QuestCreate.md`](docs/Quest/QuestCreate.md) | `QuestCreate` |
| [`docs-full-ko/Quest/QuestDemo.md`](docs-full-ko/Quest/QuestDemo.md) | [`docs/Quest/QuestDemo.md`](docs/Quest/QuestDemo.md) | `QuestDemo` |
| [`docs-full-ko/Quest/QuestMean.md`](docs-full-ko/Quest/QuestMean.md) | [`docs/Quest/QuestMean.md`](docs/Quest/QuestMean.md) | `QuestMean` |
| [`docs-full-ko/Quest/QuestMode.md`](docs-full-ko/Quest/QuestMode.md) | [`docs/Quest/QuestMode.md`](docs/Quest/QuestMode.md) | `QuestMode` |
| [`docs-full-ko/Quest/QuestP.md`](docs-full-ko/Quest/QuestP.md) | [`docs/Quest/QuestP.md`](docs/Quest/QuestP.md) | `QuestP` |
| [`docs-full-ko/Quest/QuestPdf.md`](docs-full-ko/Quest/QuestPdf.md) | [`docs/Quest/QuestPdf.md`](docs/Quest/QuestPdf.md) | `QuestPdf` |
| [`docs-full-ko/Quest/QuestQuantile.md`](docs-full-ko/Quest/QuestQuantile.md) | [`docs/Quest/QuestQuantile.md`](docs/Quest/QuestQuantile.md) | `QuestQuantile` |
| [`docs-full-ko/Quest/QuestRecompute.md`](docs-full-ko/Quest/QuestRecompute.md) | [`docs/Quest/QuestRecompute.md`](docs/Quest/QuestRecompute.md) | `QuestRecompute` |
| [`docs-full-ko/Quest/QuestSd.md`](docs-full-ko/Quest/QuestSd.md) | [`docs/Quest/QuestSd.md`](docs/Quest/QuestSd.md) | `QuestSd` |

### 핵심 입문 가이드 바로가기

| 파일 | 대상 함수 | 한 줄 설명 |
|---|---|---|
| [`docs/PsychBasic/GetSecs.md`](docs/PsychBasic/GetSecs.md) | `GetSecs` | OS별 고정밀 실시간 시계 조회, 사전 로드 타이밍 조언 및 정밀도 안내 |
| [`docs/PsychBasic/WaitSecs.md`](docs/PsychBasic/WaitSecs.md) | `WaitSecs` | 구간 대기·`'UntilTime'` 무드리프트 대기·`'YieldSecs'` 호출과 OS별 제약 정리 |
| [`docs/PsychBasic/Priority.md`](docs/PsychBasic/Priority.md) | `Priority` | 실시간 스케줄링 우선순위 설정과 OS X·Windows·Linux별 단계·강등·메모리 잠금 주의사항 |
| [`docs/Screen/Close.md`](docs/Screen/Close.md) | `Screen('Close')` | 온스크린 창·오프스크린 창·텍스처 단일/일괄/선택 해제 동작 정리 |
| [`docs/Screen/DrawingFinished.md`](docs/Screen/DrawingFinished.md) | `Screen('DrawingFinished')` | `Flip` 전 그리기 완료 힌트, `dontclear` 일치 규칙 및 `sync=1` 측정 주의사항 |
| [`docs/Screen/MakeTexture.md`](docs/Screen/MakeTexture.md) | `Screen('MakeTexture')` | 이미지 행렬→OpenGL 텍스처 변환, `specialFlags`·`floatprecision`·HDR·셰이더 설정 정리 |
| [`docs/Screen/DrawTexture.md`](docs/Screen/DrawTexture.md) | `Screen('DrawTexture')` | 텍스처 회전·`filterMode` 밉맵 블러·`globalAlpha`/`modulateColor`·셰이더 그리기 안내 |
| [`docs/Screen/FillRect.md`](docs/Screen/FillRect.md) | `Screen('FillRect')` | 단일/다중 사각형 채우기 행렬 형식과 전체 창 지우기 시 `Flip` 배경색 갱신 효과 |

## 논문 인용 안내 (Citation)

이 저장소의 데모를 학습하거나 연구에 활용한 뒤 논문을 작성하실 때는, Psychtoolbox 공식 안내에 따라 원본 개발팀의 다음 논문을 함께 인용해 주세요.

- Brainard, D. H. (1997). The Psychophysics Toolbox. *Spatial Vision*, 10, 433–436.
- Pelli, D. G. (1997). The VideoToolbox software for visual psychophysics: Transforming numbers into movies. *Spatial Vision*, 10, 437–442.
- Kleiner, M., Brainard, D., & Pelli, D. (2007). What's new in Psychtoolbox-3? *Perception*, 36 (ECVP Abstract Supplement).
