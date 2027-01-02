# PsychOculusVRCore('Close') — Oculus VR HMD 저수준 연결 닫기

> 📘 원문 번역본: [PsychOculusVRCore('Close') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-Close.md)

지정한 Oculus Rift 장치 연결을 닫으며, 핸들을 생략하면 열린 모든 HMD를 닫고 드라이버를 종료합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVRCore('Close', oculusPtr);   % 특정 장치만 닫기
PsychOculusVRCore('Close');              % 모든 장치 닫기 및 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | `PsychOculusVRCore('Open')`으로 얻은 Oculus 장치 핸들 | 모든 장치 종료 및 드라이버 정리(`clear PsychOculusVRCore`와 동일) |

## 주의할 점

- 지정한 핸들에 해당하는 열린 장치가 없으면 오류 없이 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-Close](https://psychtoolbox.org/docs/PsychOculusVRCore-Close) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Open')](PsychOculusVRCore-Open.md)</sub>
