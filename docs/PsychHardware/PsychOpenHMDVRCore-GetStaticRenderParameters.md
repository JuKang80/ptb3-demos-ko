# PsychOpenHMDVRCore('GetStaticRenderParameters') — 정적 렌더링 파라미터 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetStaticRenderParameters
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[projL, projR, ipd] = PsychOpenHMDVRCore('GetStaticRenderParameters', openhmdPtr [, clipNear=0.01][, clipFar=10000.0]);`

현재 설정에서 OpenHMD 장치 `openhmdPtr`의 정적 렌더링 파라미터를 가져와요.

- `clipNear` — OpenGL용 선택적 근거리 클리핑 평면이에요. 기본값은 0.01이에요.
- `clipFar` — OpenGL용 선택적 원거리 클리핑 평면이에요. 기본값은 10000.0이에요.

### 반환 인자

- `projL` — 왼쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요.
- `projR` — 오른쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요.
- `ipd` — 추정된 동공간 거리(inter-pupillar distance)예요.

일반적인 렌더링 상황에서는 projL과 projR이 보통 같다는 점에 유의하세요.
