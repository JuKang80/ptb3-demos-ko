# PsychOculusVRCore('Close') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-Close
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('Close') — Oculus VR HMD 저수준 연결 닫기](../../docs/PsychHardware/PsychOculusVRCore-Close.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
PsychOculusVRCore('Close' [, oculusPtr]);
```

Oculus Rift 장치 `oculusPtr`와의 연결을 닫습니다. 해당 장치가 열려 있지 않으면 아무 작업도 수행하지 않습니다.

선택 인자 `oculusPtr`를 생략하면 열려 있는 모든 장치를 닫고 드라이버를 종료합니다. 즉, `clear PsychOculusVRCore`를 실행했을 때와 동일한 정리 작업을 수행합니다.

### 관련 항목

`Open`
