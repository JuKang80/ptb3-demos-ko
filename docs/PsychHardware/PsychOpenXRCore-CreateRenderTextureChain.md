# PsychOpenXRCore('CreateRenderTextureChain') — 텍스처 프레젠트 체인 생성

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-CreateRenderTextureChain
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, numTextures, imageFormat] = PsychOpenXRCore('CreateRenderTextureChain', openxrPtr, eye, width, height, floatFormat, numMSAASamples);`

OpenXR 장치 `openxrPtr`용 텍스처 프레젠트 체인을 만들어요.

`eye`는 체인을 만들 눈이에요. 0 = 왼쪽/단안, 1 = 오른쪽이에요.

eye = 0인 체인만 만들면 드라이버는 Screen() stereomode 0용 단안 제시 모드로 동작해 양쪽 눈에 같은 단안 이미지를 보여줘요. eye = 1인 두 번째 체인을 만들면 드라이버는 Screen() stereomode 12용 입체 제시 모드로 전환해 왼쪽 눈과 오른쪽 눈에 서로 다른 이미지를 제시해요.

`width`와 `height`는 Psychtoolbox Screen() 이미지 처리 파이프라인이 XR 컴포지터에 제출할 한쪽 눈의 출력 이미지를 렌더링할 텍스처의 너비 x 높이예요. 왼쪽 눈과 오른쪽 눈은 동일한 `width`와 `height`를 써야 해요.

`floatFormat`은 텍스처 형식이에요. 0 = sRGB 렌더링과 출력을 위한 RGBA8 sRGB 형식, 1 = 선형 형식의 16 bpc half-float RGBA16F예요.

`numMSAASamples`는 텍셀당 사용할 샘플 수예요. 최소 1이어야 하고, MSAA 안티앨리어싱을 지원하는 구현에서는 더 클 수 있어요.

`numTextures`는 스왑 체인 안 컴포지터 텍스처의 총 개수를 반환해요.

반환값 `width`는 선택된 출력 텍스처 너비(픽셀), `height`는 출력 텍스처 높이(픽셀)예요.

`imageFormat`은 스왑체인 텍스처용으로 선택된 OpenGL 내부 텍스처 형식이에요.

같이 보기: GetNextTextureHandle
