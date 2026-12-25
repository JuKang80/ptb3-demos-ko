# PsychOpenXRCore('GetNextTextureHandle') — 다음 대상 텍스처 핸들 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-GetNextTextureHandle
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`texObjectHandle = PsychOpenXRCore('GetNextTextureHandle', openxrPtr, eye);`

OpenXR 장치 `openxrPtr`의 다음 대상 텍스처용 OpenGL 텍스처 오브젝트 핸들을 가져와요.

`eye`는 다음 텍스처 핸들을 반환할 눈이에요. 0 = 왼쪽/단안, 1 = 오른쪽이에요.

다음 XR 프레임을 렌더링할 텍스처의 GL_TEXTURE_2D 텍스처 오브젝트 이름/핸들을 `texObjectHandle`로 반환해요. 사용 중(busy)이면 -1을 반환해요.

같이 보기: CreateRenderTextureChain
