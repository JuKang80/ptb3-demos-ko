# PsychOculusVRCore('Open') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-Open
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('Open') — Oculus VR HMD 저수준 연결 열기](../../docs/PsychHardware/PsychOculusVRCore-Open.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[oculusPtr, modelName] = PsychOculusVRCore('Open' [, deviceIndex=0]);
```

Oculus VR HMD와의 연결을 열고 해당 장치에 대한 핸들 `oculusPtr`을 반환합니다.

이 호출은 인덱스가 `deviceIndex`인 HMD를 열거나, `deviceIndex`를 생략한 경우 가장 먼저 감지된 HMD를 열려고 시도합니다. `deviceIndex`에 `-1`을 전달하면 에뮬레이션된 HMD(emulated HMD)를 열 수 있습니다. 에뮬레이션된 HMD는 센서 입력을 제공하지는 않지만, 그럼에도 VR 소프트웨어의 기본적인 테스트와 디버깅을 수행할 수 있게 해 줍니다.

반환된 핸들은 다른 하위 함수들에 전달하여 장치를 제어하는 데 사용할 수 있습니다.

두 번째 반환 인자 `modelName`은 Oculus 장치의 모델명 문자열을 반환합니다.

### 관련 항목

`GetCount`, `Close`
