# PsychOculusVRCore('GetUndistortionParameters') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetUndistortionParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetUndistortionParameters') — 광학 왜곡 보정 파라미터 조회](../../docs/PsychHardware/PsychOculusVRCore-GetUndistortionParameters.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[width, height, viewPx, viewPy, viewPw, viewPh, pptax, pptay, hmdShiftx, hmdShifty, hmdShiftz, meshVertices, meshIndices, uvScaleX, uvScaleY, uvOffsetX, uvOffsetY] = PsychOculusVRCore('GetUndistortionParameters', oculusPtr, eye [, inputWidth][, inputHeight][, fov]);
```

Oculus 장치 `oculusPtr`의 렌더링 및 왜곡 보정(undistortion)에 필요한 파라미터를 반환합니다.

- `eye`: 데이터를 제공할 눈입니다. `0` = 왼쪽, `1` = 오른쪽.
- `inputWidth`: 렌더링된 입력 이미지 버퍼의 너비(픽셀 단위).
- `inputHeight`: 렌더링된 입력 이미지 버퍼의 높이(픽셀 단위).
- `fov`: 시선(line of sight) 기준 도(degree) 단위의 선택적 시야각으로 `[leftdeg, rightdeg, updeg, downdeg]` 형식입니다. `PsychOculusVR('GetFovTextureSize');`에서 반환된 `fovPort` 값을 전달할 수 있습니다. 생략하면 지정한 눈에 대해 마지막으로 `PsychOculusVR('GetFovTextureSize');`를 호출했을 때 설정된 값을 기본으로 사용합니다.

반환값:

- `[width, height]`: 클라이언트 렌더버퍼의 너비와 높이(픽셀 단위). 전달한 `inputWidth` 및 `inputHeight`와 같습니다.
- `[viewPx, viewPy, viewPw, viewPh]`: 렌더 뷰포트 `[x, y, w, h]`의 시작 `(x, y)` 위치와 너비, 높이. 현재 드라이버 설계에서는 `viewPx`와 `viewPy`가 항상 `0`이고 `viewPw`와 `viewPh`가 `width` 및 `height`와 동일하므로 당장은 대부분 쓸모가 없습니다.
- `[pptax, pptay]`: 디스플레이 중심에서 x 방향과 y 방향의 탄젠트 각도당 픽셀 수(pixels per tangens angle).
- `[hmdShiftx, hmdShifty, hmdShiftz]`: `HmdToEyeViewOffset` 3D 평행이동 벡터. 로컬 머리 기준 좌표계 원점(즉, 추적된 머리 위치)을 기준으로 한 눈의 광학 중심(optical center) 위치를 정의합니다.
- `[meshVertices, meshIndices]`: 기하학적 왜곡 보정 삼각형 메시(undistortion triangle mesh) 정의를 담은 행렬들입니다. `meshIndices`는 삼각형으로 메시를 구성하기 위해 정점 메시 `meshVertices`를 가리키는 0 기반 인덱스(0-based index) 벡터입니다. `meshVertices`는 메시 정점 수만큼의 열(column)을 가진 행렬로, 각 열이 하나의 정점을 인코딩하며 각 행(row)이 하나의 정점 속성을 인코딩합니다. 구체적인 형식 설명은 Oculus 개발자 매뉴얼을 참고합니다.
- `[uvScaleX, uvScaleY, uvOffsetX, uvOffsetY]`: 정규화 장치 좌표(normalized device coordinates)에서 텍스처 좌표에 적용하는 스케일링 계수와 오프셋입니다.

### 관련 항목

`GetFovTextureSize`
