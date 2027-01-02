# PsychOculusVRCore('EndFrameTiming') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-EndFrameTiming
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('EndFrameTiming') — 렌더·제시 사이클 종료 표시](../../docs/PsychHardware/PsychOculusVRCore-EndFrameTiming.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
PsychOculusVRCore('EndFrameTiming', oculusPtr);
```

Oculus 장치 `oculusPtr`에 대한 새 3D 헤드 트래킹 렌더링 및 제시(presentation) 사이클의 종료를 표시합니다.

보통 사용자가 이 함수를 직접 호출할 필요는 없으며, `Screen('Flip')`이 적절한 시점에 자동으로 호출해 줍니다.

### 관련 항목

`StartRender`
