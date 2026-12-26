# PsychOpenHMDVRCore('GetFovTextureSize') — 권장 렌더버퍼 크기 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetFovTextureSize
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, fovPort] = PsychOpenHMDVRCore('GetFovTextureSize', openhmdPtr, eye, metersPerTanAngleAtCenter [, fov=[HMDRecommended]]);`

OpenHMD 장치 `openhmdPtr`의 클라이언트 렌더버퍼 권장 크기를 반환해요.

- `eye` — 크기를 제공할 눈이에요. 0 = 왼쪽, 1 = 오른쪽이에요.
- `metersPerTanAngleAtCenter` — 디스플레이 광학 중심에서 라디안 탄젠트 각도당 미터예요. 1보다 큰 인자를 곱하면 성능을 낮추는 대신 품질을 높이고, 1보다 작으면 품질을 낮추는 대신 성능을 높여요.
- `fov` — 선택적 시야각으로, 시선 방향 기준 도(degree) 단위 `[leftdeg, rightdeg, updeg, downdeg]`예요. 생략하면 OpenHMD 런타임에 좋은 기본 시야각을 물어 그 값을 써요.

### 반환 인자

- `width` — 프레임버퍼의 최소 권장 너비(픽셀)예요.
- `height` — 프레임버퍼의 최소 권장 높이(픽셀)예요.
- `fovPort` — `width` x `height` 계산에 최종 사용한 시야각(도)이에요.

같이 보기: GetUndistortionParameters
