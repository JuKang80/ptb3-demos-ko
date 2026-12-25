# PsychOpenXRCore('GetFovTextureSize') — 권장 렌더버퍼 크기 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-GetFovTextureSize
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, recMSAASamples, maxMSAASamples, maxWidth, maxHeight] = PsychOpenXRCore('GetFovTextureSize', openxrPtr, eye);`

OpenXR 장치 `openxrPtr`용 클라이언트 렌더버퍼의 권장 크기를 반환해요.

`eye`는 어느 눈의 크기를 제공할지예요. 0 = 왼쪽, 1 = 오른쪽이에요.

반환값 `width`는 프레임버퍼의 권장 너비(픽셀), `height`는 권장 높이(픽셀)예요.

`recMSAASamples`는 MSAA 안티앨리어싱용 픽셀당 권장 샘플 수로, 1보다 큰 값은 MSAA를 쓰라는 뜻이에요.

`maxMSAASamples`는 런타임이 지원하는 최대 MSAA 샘플 수예요.

`maxWidth`와 `maxHeight`는 런타임이 지원하는 프레임버퍼의 최대 너비와 높이(픽셀)예요.
