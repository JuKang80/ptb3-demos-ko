# PsychOpenHMDVRCore('GetCorrectionShaders') — VR 워프 패스 GLSL 셰이더 조회

지정한 OpenHMD 장치의 광학 왜곡 보정 워프(warp) 패스에 사용할 GLSL 버텍스·프래그먼트 셰이더 소스 코드를 반환합니다.

## 자주 쓰는 예시

```matlab
[vertexShaderSrc, fragmentShaderSrc] = PsychOpenHMDVRCore('GetCorrectionShaders', openhmdPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `vertexShaderSrc`, `fragmentShaderSrc` *(반환)* | VR 워프 패스용 GLSL 버텍스·프래그먼트 셰이더 소스 문자열 | — |

## 주의할 점

- 주로 Psychtoolbox 내부 왜곡 보정 렌더링 파이프라인을 구성할 때 `GetUndistortionParameters`와 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetCorrectionShaders](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetCorrectionShaders) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetUndistortionParameters')](PsychOpenHMDVRCore-GetUndistortionParameters.md)</sub>
