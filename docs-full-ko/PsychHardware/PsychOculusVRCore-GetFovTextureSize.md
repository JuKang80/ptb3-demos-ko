# PsychOculusVRCore('GetFovTextureSize') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetFovTextureSize
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetFovTextureSize') — 눈별 권장 렌더버퍼 크기 조회](../../docs/PsychHardware/PsychOculusVRCore-GetFovTextureSize.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[width, height, fovPort] = PsychOculusVRCore('GetFovTextureSize', oculusPtr, eye [, fov=[HMDRecommended]][, pixelsPerDisplay=1]);
```

Oculus 장치 `oculusPtr`용 클라이언트 렌더버퍼(renderbuffer)의 권장 크기를 반환합니다.

- `eye`: 크기를 조회할 눈입니다. `0` = 왼쪽, `1` = 오른쪽.
- `fov`: 시선(line of sight) 기준 도(degree) 단위의 선택적 시야각(field of view)으로 `[leftdeg, rightdeg, updeg, downdeg]` 형식입니다. `fov`를 생략하면 Oculus 런타임에 적절한 기본 시야각을 요청하여 그 값을 사용합니다. 시야각은 현재 선택된 사용자의 Oculus 사용자 프로필 설정에 따라 달라질 수 있습니다.
- `pixelsPerDisplay`: 왜곡 중심(center of distortion)에서 디스플레이 픽셀 수 대비 렌더 타겟 픽셀 수의 비율입니다. 생략 시 기본값은 `1.0`입니다. 값을 낮추면 화질은 떨어지지만 성능을 높일 수 있습니다.

반환값은 프레임버퍼의 최소 권장 너비(픽셀 단위)인 `width`, 최소 권장 높이(픽셀 단위)인 `height`, 그리고 `width` x `height` 계산에 최종적으로 사용된 도 단위의 시야각 `fovPort`입니다.

### 관련 항목

`GetUndistortionParameters`
