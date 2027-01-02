# ATIRadeonperf — PsychGPUControl용 GPU 설정 도우미 실행 파일

`PsychGPUControl()`이 시스템 셸(`system()`)을 통해 별도 프로세스로 호출하여 ATI/AMD GPU 설정 작업을 수행하는 사전 컴파일 실행 파일(`ATIRadeonperf_Linux`, `ATIRadeonperf_Windows.exe`)입니다.

## 자주 쓰는 예시

```matlab
% 직접 실행하지 않고 PsychGPUControl()을 통해 내부적으로 호출
help PsychGPUControl;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(내부 도우미 바이너리)* | `PsychGPUControl()`이 운영체제별 실행 파일(`ATIRadeonperf_Linux` / `ATIRadeonperf_Windows.exe`)을 자동 호출 | — |

## 주의할 점

- ATI/AMD 독점 ADL SDK의 저수준 API를 사용하며, SDK 라이선스 정책에 따라 소스 코드가 아닌 사전 컴파일 바이너리 형태로만 배포됩니다.
- 자유·오픈소스 라이선스가 아닌 서드파티 바이너리이며, `PsychContributed` 폴더 항목 특성상 공식 지원 보증 대상이 아닙니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychContributed](https://psychtoolbox.org/docs/PsychContributed) · 확인: 2026-12-26 · 관련: [PsychContributed](PsychContributed.md), [gpuclockctrl](gpuclockctrl.md)</sub>
