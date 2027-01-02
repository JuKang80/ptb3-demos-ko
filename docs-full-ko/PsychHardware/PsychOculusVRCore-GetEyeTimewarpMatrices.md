# PsychOculusVRCore('GetEyeTimewarpMatrices') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyeTimewarpMatrices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetEyeTimewarpMatrices') — 타임워프 회전 행렬 조회](../../docs/PsychHardware/PsychOculusVRCore-GetEyeTimewarpMatrices.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[eyeRotStartMatrix, eyeRotEndMatrix] = PsychOculusVRCore('GetEyeTimewarpMatrices', oculusPtr, eye [, waitForTimewarpPoint=0]);
```

Oculus 장치 `oculusPtr`의 타임워프 기반 왜곡 보정(timewarped undistortion)에 사용할 눈 워프(warp) 회전 행렬을 반환합니다.

- `eye`: 데이터를 제공할 눈입니다. `0` = 왼쪽, `1` = 오른쪽.
- `waitForTimewarpPoint`: `1`로 설정하면 다음 타임워프 시점(time warp point)에 도달할 때까지 호출 스레드의 실행을 대기시킵니다. 기본값은 `0`입니다.

반환값은 지정한 눈에 대한 4x4 행렬 `eyeRotStartMatrix`와 `eyeRotEndMatrix`입니다.

### 관련 항목

(없음)
