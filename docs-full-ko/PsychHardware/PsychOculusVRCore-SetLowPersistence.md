# PsychOculusVRCore('SetLowPersistence') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-SetLowPersistence
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('SetLowPersistence') — OLED 저잔상(Low Persistence) 모드 설정](../../docs/PsychHardware/PsychOculusVRCore-SetLowPersistence.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
oldPersistence = PsychOculusVRCore('SetLowPersistence', oculusPtr [, lowPersistence]);
```

Oculus 장치 `oculusPtr` 디스플레이 패널의 저잔상(low persistence) 모드를 활성화하거나 비활성화합니다.

- `lowPersistence`: `1` = 저잔상 모드 활성화, `0` = 저잔상 모드 비활성화.

저잔상 모드에서는 픽셀이 비디오 화면 주사(refresh) 기간의 일부 시간 동안만 점등되므로, 원활추종 안구 운동(smooth pursuit eye movements)이나 기타 셔터링(shuttering) 효과로 인한 모션 블러(motion blur)를 줄일 수 있습니다. 다만 디스플레이 밝기가 감소하며, 깜박임(flicker)에 민감한 사람은 깜박임을 더 크게 인지할 수 있습니다.

이전 `oldPersistence` 설정값을 반환합니다.

### 관련 항목

(없음)
