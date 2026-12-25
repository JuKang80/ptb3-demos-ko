# PsychOpenXRCore('CreateAndStartSession') — XR 세션 생성·초기화·시작

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-CreateAndStartSession
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`videoRefreshDuration = PsychOpenXRCore('CreateAndStartSession', openxrPtr, deviceContext, openGLContext, openGLDrawable, openGLConfig, openGLVisualId, use3DMode, multiThreaded [, srcTexIds]);`

OpenXR 장치 `openxrPtr`용 XR 세션을 만들고 초기화해 시작해요.

다음 파라미터는 OpenGL과 OpenXR의 연동(interop) 설정에 필요해요. 표시할 이미지 텍스처를 공유하는 데 쓸 OpenGL 컨텍스트와 그 설정을 정의하며, Linux에서는 X11/GLX/XLib를, Windows에서는 Win32 윈도잉을 써요.

- `deviceContext`: OS별 장치 컨텍스트예요. Linux에서는 X11 X-Server Display*, Windows에서는 WGL 컨텍스트 생성에 쓴 HDC예요.
- `openGLContext`: OpenGL 컨텍스트 핸들이에요. Linux/X11/GLX에서는 GLXContext, Windows WGL에서는 HGLRC예요.
- `openGLDrawable`: Linux/X11/GLX에서는 GLXDrawable, Windows에서는 HWND 창 핸들이에요.
- `openGLConfig`: Linux/X11/GLX에서는 GLXFBConfig이고, Windows에서는 0(미사용)이에요.
- `openGLVisualId`: Linux/X11/GLX에서 GLXFBConfig/GLXDrawable 생성에 쓴 X11 visual id이고, Windows에서는 0(미사용)이에요.
- `use3DMode`: 순수 단안(monoscopic)이나 입체(stereoscopic) 렌더링을 요청하면 0이어야 하고, 예를 들어 OpenGL을 통한 3D 장면처럼 완전한 3D 원근 정확 렌더링을 요청하려면 1이에요.
- `multiThreaded`: 0이 아닌 값으로 제공하면 비동기 프레젠터 스레드를 써서 자극 제시 스케줄링을 개선하려 해요. 0은 그런 스레드를 쓰지 않음, 1은 필요할 때만, 2는 세션 전체 기간 동안 상시 사용이에요.
- `srcTexIds`: Screen() finalizedFBO 백킹 텍스처와 FBO의 선택적 텍스처·FBO 핸들로, 멀티스레드 모드에서 일부 MS-Windows OpenXR 런타임의 결함에 대한 우회책에 필요해요. 형식은 `srcTexIds = [leftTex, rightTex, leftFbo, rightFbo]`예요. 드라이버는 효율적인 텍스처 기반 방식을 쓰려 하지만, 필요하면 FBO 기반 방식으로 폴백해요. 이 폴백 경로는 더 느리고 MSAA가 아닌 콘텐츠만 처리할 수 있어요. 생략하면 이 우회책을 쓰지 않아 잠재적으로 성능은 높아지지만, 일부 Windows OpenXR 런타임에서는 오작동·멈춤·충돌이 생길 가능성이 커요.

## 반환 정보

`videoRefreshDuration`은 XR 디스플레이 장치의 비디오 주사 지속 시간(초)으로, 알 수 있을 때 반환해요. 정보를 조회할 수 없으면 소비자용 HMD의 가장 흔한 값 중 하나인 90 Hz 주사율(refresh rate)에 해당하는 폴백 값 0.011초를 반환해요.

같이 보기: Open, Close
