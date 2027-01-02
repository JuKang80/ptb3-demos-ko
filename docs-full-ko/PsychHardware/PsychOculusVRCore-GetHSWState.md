# PsychOculusVRCore('GetHSWState') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetHSWState
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetHSWState') — 건강·안전 경고 표시 상태 조회·해제](../../docs/PsychHardware/PsychOculusVRCore-GetHSWState.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
showHSW = PsychOculusVRCore('GetHSWState', oculusPtr [, dismiss]);
```

Oculus 장치 `oculusPtr`에서 건강 및 안전 경고(health and safety warnings) 팝업을 표시해야 하는지 여부를 반환합니다.

- `showHSW`: 현재 시점에 팝업을 표시해야 하면 `1`, 그렇지 않으면 `0`입니다.
- 선택 인자 `dismiss`를 `1`로 설정하면 사용자가 건강 및 안전 경고 팝업을 해제했음을 런타임에 알릴 수 있습니다.

이 경고의 표시는 Oculus VR 라이선스 약관에 따라 의무적으로 요구됩니다.

### 관련 항목

(없음)
