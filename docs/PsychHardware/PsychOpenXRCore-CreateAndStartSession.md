# PsychOpenXRCore('CreateAndStartSession') — XR 세션 생성·초기화·시작

OpenGL과 OpenXR 간 텍스처 공유(interop)를 구성해 XR 세션을 생성하고 시작합니다.

## 자주 쓰는 예시

```matlab
videoRefreshDuration = PsychOpenXRCore('CreateAndStartSession', openxrPtr, ...
    deviceContext, openGLContext, openGLDrawable, openGLConfig, openGLVisualId, 1, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `deviceContext` | OS별 장치 컨텍스트(Linux X11 `Display*`, Windows WGL `HDC`) | 필수 |
| `openGLContext` | OpenGL 컨텍스트 핸들(Linux `GLXContext`, Windows `HGLRC`) | 필수 |
| `openGLDrawable` | OpenGL 드로어블(Linux `GLXDrawable`, Windows `HWND`) | 필수 |
| `openGLConfig` | Linux `GLXFBConfig`(Windows에서는 `0`) | 필수 |
| `openGLVisualId` | Linux X11 visual ID(Windows에서는 `0`) | 필수 |
| `use3DMode` | `0`=단안·입체 2D 렌더링, `1`=OpenGL 기반 3D 원근 렌더링 | 필수 |
| `multiThreaded` | 비동기 프레젠터 스레드 사용(`0`=미사용, `1`=필요 시만, `2`=세션 전체 상시) | 필수 |
| `srcTexIds` | `[leftTex, rightTex, leftFbo, rightFbo]` 백킹 텍스처·FBO 핸들(Windows 멀티스레드 우회용) | 우회 미사용 |
| `videoRefreshDuration` *(반환)* | XR 디스플레이 주사 간격(초; 조회 불가 시 90 Hz 기준 폴백 `0.011`) | — |

## 주의할 점

- 보통 사용자 스크립트에서 직접 호출하지 않고 `PsychVRHMD`·`PsychOpenXR` 내부 창 초기화 과정에서 호출합니다.
- `srcTexIds`를 생략하면 성능이 나아질 수 있지만 일부 Windows OpenXR 런타임의 멀티스레드 모드에서 오작동·멈춤·충돌이 발생할 수 있으며, FBO 폴백 경로는 더 느리고 비-MSAA 콘텐츠만 처리합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-CreateAndStartSession](https://psychtoolbox.org/docs/PsychOpenXRCore-CreateAndStartSession) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Open')](PsychOpenXRCore-Open.md), [PsychOpenXRCore('Close')](PsychOpenXRCore-Close.md), [PsychOpenXRCore('PresenterThreadEnable')](PsychOpenXRCore-PresenterThreadEnable.md)</sub>
