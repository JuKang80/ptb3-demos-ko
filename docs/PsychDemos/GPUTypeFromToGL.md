# GPUTypeFromToGL — OpenGL 객체와 GPU 객체 간 데이터 전송

> 📘 원문 번역본: [GPUTypeFromToGL — 원문 충실 번역](../../docs-full-ko/PsychDemos/GPUTypeFromToGL.md)

Psychtoolbox의 OpenGL 객체(텍스처·오프스크린 창·프레임버퍼)와 `GPUmat` 등 GPU 컴퓨팅 객체 사이에서 데이터를 상호 변환하고 CUDA 매핑 수명 주기를 제어합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat'); % 사전 초기화 필수
gpuMatrix = GPUTypeFromToGL(0, srcTexture, 0);                   % OpenGL 텍스처 -> GPU 객체
dstTexture = GPUTypeFromToGL(1, gpuMatrix, 0, dstTexture);       % GPU 객체 -> OpenGL 텍스처 재활용
GPUTypeFromToGL(4);                                              % 창 닫기 전 전체 OpenGL 객체 캐시 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 작업 코드: `0`(OpenGL→GPU), `1`(GPU→OpenGL), `2`(매핑 해제), `3`(단일 객체 제거), `4`(전체 제거), `5`(읽기 전용 CUDA 포인터), `6`(쓰기 전용 CUDA 포인터) | 필수 |
| `inObj` | 입력 객체 핸들(OpenGL 핸들/구조체 또는 GPU 객체) | `cmd=4` 외 필수 |
| `glObjType` | OpenGL 객체 유형(`0`: PTB 텍스처/오프스크린 창, `1`: 저수준 OpenGL 구조체, `2`: 가상 프레임버퍼) | `0` |
| `outObj` | 기존 출력 객체를 재활용할 때 전달하는 대상 객체 | 새로 생성 |
| `keepmapped` | `1`이면 변환 뒤에도 GPU 컴퓨팅 API 매핑 유지, `0`이면 즉시 해제 | `0` |
| `mapflags` | CUDA-OpenGL 리소스 매핑 시 전달하는 내부 플래그 | `-1` |

## 주의할 점

- 호출 전 반드시 `PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat')`로 GPGPU 지원을 초기화해야 합니다.
- `keepmapped=1`을 썼다면 해당 객체를 `Screen()`이나 OpenGL 그리기에 다시 쓰기 전에 반드시 `cmd=2`로 매핑을 해제해야 합니다.
- `Screen('Close', x)` 전에는 `cmd=3`, `Screen('CloseAll')`·`sca` 전에는 `cmd=4`로 객체를 제거해야 하며, `cmd=3`·`4`는 수 ms 이상 드는 고비용 작업이므로 꼭 필요할 때만 호출합니다. 파일 위치는 `Psychtoolbox/PsychGPGPU/GPUTypeFromToGL.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GPUTypeFromToGL](https://psychtoolbox.org/docs/GPUTypeFromToGL) · 확인: 2026-12-26 · 관련: [PsychGPGPU](PsychGPGPU.md), [GPGPUDemos](GPGPUDemos.md), [GPUFFTDemo1](GPUFFTDemo1.md), [PsychImaging](../PsychImaging.md)</sub>
