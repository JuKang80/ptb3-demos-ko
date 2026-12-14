% Psychtoolbox:PsychDemos
%
% help Psychtoolbox     % 전체 개요를 보려면 이 줄을 삼중 클릭하고 Enter를 누르세요.
% help PsychDemos       % 데모를 보려면 이 줄을 삼중 클릭하고 Enter를 누르세요.
%
%
%    PsychExampleExperiments - 다양한 과제용 실제 실험 스크립트가 들어 있는
%                              하위 폴더로, 사용자가 기여했습니다.
%
%    AlphaImageDemo          - OpenGL alpha blending을 보여주는 간단한 데모.
%    AlphaRotateDemo         - AlphaImageDemoOSX의 변형으로, 회전된 그리기를 보여줍니다.
%    ApriltagsDemo           - fiducial April tag 마커 추적용 apriltag 라이브러리의 사용법을 보여줍니다.
%    ArcDemo                 - 'FrameArc', 'FillArc' 함수를 보여줍니다.
%    ARToolkitDemo           - ARToolkit으로 라이브 비디오 속 3D 물체를 추적하고 시각화합니다.
%    AudioTunnel3DDemo       - OpenAL로 3D 공간 음향을 구현하는 아주 대략적인 데모.
%    AudioTunnel3DDemo2      - OpenAL로 3D 공간 음향을 구현하는 또 다른 대략적인 데모.
%    BasicAMAndMixScheduleDemo - 사운드 스케줄, 볼륨 제어, 진폭 변조, 다중 음성의 오디오 믹싱 기본 사용법을 보여줍니다.
%    BasicSoundChannelHoppingDemo - 멀티채널 사운드카드의 개별 채널에 접근하는 방법을 보여줍니다.
%    BasicSoundInputDemo     - PsychPortAudio()를 이용한 사운드 캡처의 기본 사용법을 보여줍니다.
%    BasicSoundOutputDemo    - PsychPortAudio()를 이용한 사운드 재생의 기본 사용법을 보여줍니다.
%    BasicSoundPhaseShiftDemo - 실시간 위상 이동 사인 톤의 재생을 보여줍니다.
%    BasicSoundScheduleDemo  - PsychPortAudio()로 사운드 스케줄과 버퍼를 사용하는 기본 사용법을 보여줍니다.
%    BlurredMipmapDemo       - OpenGL mip-mapping으로 라이브 비디오나 영화에 블러를 적용합니다.
%    BlurredVideoCaptureDemo - 라이브 비디오에 GPU 가속 이미지 필터를 적용하는 방법을 보여줍니다.
%    BubbleDemo              - GazeContingentDemoOSX와 비슷하지만 aperture가 여러 개입니다.
%    CalDemo                 - 보정(calibration) 구조체와 관련 루틴의 사용법을 보여줍니다.
%    ClutAnimDemo            - 조회 테이블(lookup table) 애니메이션을 보여줍니다.
%    ContrastModulatedNoiseTheClumsyStyleDemo - 대비 변조 노이즈를 만드는 방법을 보여줍니다.
%                                               투박하고 비효율적이지만 오래된 하드웨어에서도 동작합니다.
%
%    ContrastModulatedNoiseTheElegantStyleDemo - 대비 변조 노이즈를 만드는 방법을 보여줍니다.
%                                                우아하고 효율적이지만 최신 하드웨어가 필요합니다.
%
%    DatarecordingFromISCANDemo - ISCAN eye tracker에서 시선 샘플을 비동기로 수집하고 타임스탬프를 기록하는 템플릿.
%    DatarecordingFromSerialPortDemo - 시리얼 포트에서 비동기로 데이터를 수집하고 타임스탬프를 기록하는 템플릿.
%    DelayedSoundFeedbackDemo - 지연 시간을 정밀하게 제어하는 PsychPortAudio() 기반 오디오 피드백 루프를 보여줍니다.
%    DKLDemo                 - DKL 색공간을 보여줍니다.
%    DotDemo                 - Screen('DrawDots)로 점을 애니메이션합니다.
%    DotDemoStencil          - stencil buffer 사용을 보여주는 점 운동 데모.
%    DotRotDemo              - 점 회전 운동 데모.
%    DrawFormattedTextDemo   - DrawFormattedText()로 서식 있는 텍스트를 그리는 방법을 보여줍니다.
%    DrawFormattedText2Demo  - 더 많은 옵션을 제공하는 DrawFormattedText2()로 서식 있는 텍스트를 그리는 방법을 보여줍니다.
%    DrawHighQualityUnicodeTextDemo - 고품질의 안티에일리어싱된 유니코드 텍스트 그리기를 보여줍니다.
%    DrawManuallyAntiAliasedTextDemo - 특수한 용도의 응용 프로그램용으로 텍스트를 수동으로 안티에일리어싱합니다.
%    DrawMirroredTextDemo    - 좌우 반전된 텍스트를 그리는 방법을 보여줍니다.
%    DrawSomeTextDemo        - 'DrawText'를 사용하는 아주 간단한 예제.
%    DriftDemo               - 텍스처를 이용한 격자 애니메이션.
%    DriftDemo2              - 텍스처 하나로 격자를 더 효율적으로 애니메이션.
%    DriftDemo3              - 일부 제약이 있는 상황에서 격자를 한층 더 효율적으로 애니메이션.
%    DriftDemo4              - 셰이더를 지원하는 그래픽 하드웨어에서 격자를 매우 효율적으로 애니메이션.
%    DriftDemo5              - alpha blending과 컬러 마스킹을 이용한 이중 격자 애니메이션.
%    DriftDemo6              - 셰이더를 지원하는 그래픽 하드웨어에서 이중 격자를 매우 효율적으로 애니메이션.
%    DriftWaitDemo           - 애니메이션의 최적 타이밍을 잡는 방법을 보여줍니다.
%    ECVP2013                - ECVP2013 초보자 튜토리얼용 데모.
%    ErrorCatchDemo          - 오류를 우아하게 처리하는 방법(try/catch).
%    ExpandingRingsDemo      - GLSL procedural texture로 확장하는 링 자극을
%                              만드는 방법을 보여줍니다.
%    FastFilteredNoiseDemo   - 빠른 셰이더 기반 노이즈 필터링.
%    FastMaskedNoiseDemo     - FastNoiseDemo와 비슷하지만, 노이즈 패치를
%    FastNoiseDemo           - 노이즈 자극을 빠르게 그리는 방법에 대한 데모 및 벤치마크.
%                              aperture를 통해 그려 빠른 마스킹을 보여줍니다.
%    FitGammaDemo            - gamma fitting 루틴 FitGamma를 보여줍니다.
%    FontDemo                - 글꼴 사용 가능 여부를 확인하고 글꼴을 설정하는 방법.
%    GarboriumDemo           - alpha-blending, 'DrawTextures' 배치 그리기, PTB imaging pipeline을
%                              이용해 많은 Gabor를 겹쳐 그리는 방법을 보여줍니다.
%    GazeContingentDemo      - 간단한 gaze contingent 디스플레이의 구현
%    GPGPUDemos              - Psychtoolbox로 GPGPU 컴퓨팅을 하는 데모.
%    GratingDemo             - 화면에 격자를 기본적으로 표시.
%    HDRMinimalisticOpenGLDemo - HDR 디스플레이에 OpenGL 3D 자극을 렌더링하는 기본 데모.
%    HDRViewer               - HDR 디스플레이에서 HDR 이미지를 표시하는 간단한 이미지 뷰어.
%    ImageUndistortionDemo   - 이미지에 GPU 가속 기하학적 왜곡을 적용하는 방법을 보여줍니다.
%    ImageWarpingDemo        - 이미지 영역에 GPU 가속 워핑을 적용하는 방법을 보여줍니다.
%    ImagingStereoMoviePlayer - 스테레오 영화용 최소한의 플레이어이며 HDR과 VR도 지원합니다.
%    IsomerizationsInDishDemo - 페트리 접시 속 망막의 광수용체 이성화(isomerization)를 계산합니다.
%    IsomerizationsInEyeDemo  - 사람 눈의 광수용체 이성화를 계산합니다.
%    KbDemo                  - 폴링 방식 키보드 입력 함수 KbCheck, KbName, KbWait를 보여줍니다.
%    KbQueueDemo             - 키보드 누름/해제, 마우스/조이스틱 버튼 누름/해제를 백그라운드에서 기록합니다.
%    Kinect3DDemo            - Kinect의 데이터를 캡처해 텍스처가 입혀진 3D 포인트 클라우드나 메시로 표시합니다.
%    KinectDemo              - Kinect에서 비디오와 깊이 데이터를 캡처해 표시합니다.
%    LinesDemo               - DotDemo와 비슷하게 많은 선을 효율적으로 그립니다.
%    LineStippleDemo         - 점선과 파선을 그립니다.
%    MandelbrotDemo          - GLSL procedural texture로 만델브로 프랙털 집합을
%                              시각화합니다.
%    MinExpEntStairDemo      - 최소 기대 엔트로피(minimum expected entropy) 계단법 사용 데모.
%    MouseMotionRecordingDemo - KbQueue로 마우스 움직임을 기록합니다.
%    MouseTraceDemo          - 화면을 돌아다니는 마우스를 추적하고 윤곽을 그립니다.
%    MouseTraceDemo2         - 더 효율적인 마우스 추적과 윤곽 그리기.
%    MouseTraceDemo3         - MouseTraceDemo2와 비슷하지만 마우스 여러 개를 지원합니다.
%    MovieDemos              - 하위 폴더: 영화 재생 방법을 다루는 데모.
%    MovingLineDemo          - 평판 디스플레이의 아티팩트를 보여주기 위해 수평으로 움직이는 선 몇 개를 표시합니다.
%    MultiTouchDemo          - 터치스크린과 터치패드에서 (멀티)터치 입력을 받는 방법을 보여줍니다.
%    MultiTouchMinimalDemo   - 터치스크린과 터치패드에서 (멀티)터치 입력을 받는 더 최소한의 예제.
%    MultiTouchPinchDemo     - 터치스크린에서 두 손가락 핀치 제스처를 감지하고 처리하는 방법을 보여줍니다.
%    NomogramDemo            - 광수용체 노모그램을 계산합니다.
%    OldNewRecogExp          - 완전한 old-new 재인 실험.
%    OpenEXRImages           - 하위 폴더: OpenEXR HDR 샘플 이미지 파일.
%    OpenGL4MatlabDemos      - 하위 폴더: MOGL OpenGL 함수 사용법을 다루는 데모.
%    PanelFitterDemo         - 내장 panel fitter의 사용법을 보여줍니다.
%    ProceduralColorGratingDemo - 컬러 격자를 빠르게 그리는 데모.
%    ProceduralGaborDemo     - procedural texture로 Gabor를 빠르게 그리는 데모.
%    ProceduralGarboriumDemo - GarboriumDemo와 같지만 procedural gabor 그리기를 사용합니다.
%    ProceduralNoiseDemo     - procedural texturing으로 노이즈 패치를 빠르게 그리는 데모.
%    ProceduralSmoothedApertureSineGratingDemo - 부드러운 aperture 사인 격자를 빠르게 그리는 데모.
%    ProceduralSmoothedDiscsDemo - 부드러운 aperture 원판을 빠르게 그리는 데모.
%    ProceduralSmoothedDiscMaskDemo - 마스크로 쓰는 부드러운 aperture 원판을 빠르게 그리는 데모.
%    ProceduralSquareWaveDemo - 구형파 격자를 빠르게 그리는 데모.
%    PsychExampleExperiments - 실제 실험 샘플이며, 사용자가 기여한 경우가 많습니다.
%    PsychRTBoxDemo          - RTBox 반응 시간 버튼 응답 상자의 기본 사용법을 보여줍니다.
%    PsychTutorials          - 특정 효과를 구현하는 방법을 다루는 튜토리얼.
%    RaspberryPiGPIODemo     - Raspian GNU/Linux를 실행하는 RaspberryPi에서 GPIO의 기본 사용법을 보여줍니다.
%    ReceivingTriggerFromSerialPortDemo - 시리얼 포트에서 비동기로 트리거를 수집하고 타임스탬프를 기록하는 템플릿.
%    RenderDemo              - CIE xyY를 색 패치로 렌더링합니다.
%    SadowskiDemo            - "Sadowski" 색 잔상 효과를 보여줍니다.
%    SimpleHDRDemo           - HDR 디스플레이를 사용하는 최소한의 데모로, 기본적인 자극 몇 가지를 보여줍니다.
%    SimpleHDRLinuxStereoDemo - SimpleHDRDemo와 비슷하지만 입체 HDR 자극을 위한 Linux/X11 스테레오 핵을 사용합니다.
%    SimpleImageMixingDemo   - 두 이미지를 alpha-blending으로 섞는 방법을 보여줍니다. 두 마스크 사이를 서서히 변형하는 alpha-mask를 사용합니다.
%                              더 복잡한 기법 시연은 ImageMixingTutorial을 참고하세요.
%    SimpleSoundScheduleDemo - PsychPortAudio로 사운드 스케줄을 사용하는 간단한 데모.
%    SimpleVoiceTriggerDemo  - PsychPortAudio로 간단한 음성 트리거를 구현한 데모.
%    SpriteDemo              - 마우스를 따라다니는 이미지를 애니메이션합니다.
%    StereoDemo              - CrystalEyes 같은 스테레오 디스플레이를 구동합니다.
%    StereoViewer            - 스테레오 이미지 쌍을 보는 간단한 뷰어.
%    TurnTableDemo           - 내면의 DJ를 깨워 보세요! 고급 PsychPortAudio 사용과 PowerMate 사용 데모.
%    ValetonVanNorrenDemo    - V-VN (1983) 원추 적응 모델을 구현한 코드를 연습합니다.
%    VideoCaptureDemo        - 비디오 캡처 함수의 간단한 데모.
%    VideoCaptureToMatlabDemo - 캡처한 라이브 비디오를 Octave나 Matlab에 이미지 행렬로 반환하는 데모.
%    VideoDelayLoopMiniDemo  - 지연 시간을 조절할 수 있는 지연 시각 피드백.
%    VideoDVCamCaptureDemo   - DV 소비자용 카메라에서 비디오 캡처와 녹화를 보여줍니다.
%    VideoIPWebcamCaptureDemo - Android용 IPWebcam 앱을 통해 Android 기기에서 비디오를 캡처하는 데모.
%    VideoMultiCameraCaptureDemo - Linux와 OSX에서 여러 대의 firewire 카메라로 시간 동기화된 고성능 캡처 및 녹화를 하는 데모.
%    VideoOfflineCaptureDemo - 비디오를 내부 메모리에 캡처한 뒤 캡처를 중지한 후 반환합니다.
%    VideoRecordingDemo      - 캡처한 비디오를 오디오와 함께 영화 파일로 녹화합니다.
%    VideoTextureExtractionDemo - 비디오 캡처와 컴퓨터 기반 추적을 이용해 비디오 속 물체의 텍스처를 추출합니다.
%    VignettingCorrectionDemo - 디스플레이 비네팅 보정(devignetting), 즉 픽셀별 gain 보정을 수행하는 방법을 보여줍니다.
%    VRHMDDemo                - 가상 현실 헤드 마운트 디스플레이(HMD)를 가장 기본적인 방법으로 사용하는 방법을 보여줍니다.
%
