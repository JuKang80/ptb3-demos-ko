# PsychOculusVRCore('Open') — Oculus VR HMD 저수준 연결 열기

> 📘 원문 번역본: [PsychOculusVRCore('Open') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-Open.md)

지정한 인덱스의 Oculus VR HMD(또는 에뮬레이션 HMD)에 저수준 연결을 열고 장치 핸들과 모델명을 반환합니다.

## 자주 쓰는 예시

```matlab
[oculusPtr, modelName] = PsychOculusVRCore('Open', 0);
fprintf('연결된 HMD: %s\n', modelName);
PsychOculusVRCore('Close', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | HMD 장치 인덱스 (`0`부터 시작; `-1`=센서 입력 없는 디버깅용 에뮬레이션 HMD) | `0` (첫 감지 장치) |
| `oculusPtr` *(반환)* | 열린 Oculus 장치 핸들 | — |
| `modelName` *(반환)* | Oculus 장치 모델명 문자열 | — |

## 주의할 점

- 물리 HMD가 없을 때도 `deviceIndex=-1`로 에뮬레이션 HMD를 열어 VR 렌더링 코드를 기본 테스트·디버깅할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-Open](https://psychtoolbox.org/docs/PsychOculusVRCore-Open) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetCount')](PsychOculusVRCore-GetCount.md), [PsychOculusVRCore('Close')](PsychOculusVRCore-Close.md)</sub>
