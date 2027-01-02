# PsychOculusVRCore('SetDynamicPrediction') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-SetDynamicPrediction
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('SetDynamicPrediction') — 동적 헤드 예측 모드 설정](../../docs/PsychHardware/PsychOculusVRCore-SetDynamicPrediction.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
oldDynamicPrediction = PsychOculusVRCore('SetDynamicPrediction', oculusPtr [, dynamicPrediction]);
```

Oculus 장치 `oculusPtr`의 동적 예측(dynamic prediction) 모드를 활성화하거나 비활성화합니다.

- `dynamicPrediction`: `1` = 동적 예측 활성화, `0` = 동적 예측 비활성화.

이전 `dynamic prediction` 설정값을 반환합니다.

### 관련 항목

(없음)
