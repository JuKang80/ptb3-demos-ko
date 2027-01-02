# PsychOculusVRCore('GetStaticRenderParameters') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetStaticRenderParameters
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetStaticRenderParameters') — 양안 OpenGL 투영 행렬 조회](../../docs/PsychHardware/PsychOculusVRCore-GetStaticRenderParameters.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[projL, projR] = PsychOculusVRCore('GetStaticRenderParameters', oculusPtr [, clipNear=0.01][, clipFar=10000.0]);
```

현재 설정에서 Oculus 장치 `oculusPtr`의 정적 렌더링 파라미터를 조회합니다.

- `clipNear`: OpenGL용 선택적 근거리 클리핑 평면(near clipping plane)입니다. 기본값은 `0.01`입니다.
- `clipFar`: OpenGL용 선택적 원거리 클리핑 평면(far clipping plane)입니다. 기본값은 `10000.0`입니다.

### 반환 인자

- `projL`: 왼쪽 눈 렌더링을 위한 4x4 OpenGL 투영 행렬(projection matrix)입니다.
- `projR`: 오른쪽 눈 렌더링을 위한 4x4 OpenGL 투영 행렬입니다.

일반적인 렌더링 시나리오에서는 `projL`과 `projR`이 대개 동일합니다.

### 관련 항목

(없음)
