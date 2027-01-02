# PsychVulkan — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychVulkan
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychVulkan — 특수 디스플레이 작업용 Vulkan API 인터페이스](../../docs/PsychGLImageProcessing/PsychVulkan.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

`PsychVulkan` — 특수 목적 작업을 위해 Vulkan 그래픽스 및 컴퓨트(compute) API와 연동합니다.

이 함수를 사용하면 Vulkan v1.1 이상을 지원하는 적합한 그래픽 및 디스플레이 하드웨어와 적합한 운영체제에서 특수 목적의 디스플레이 작업을 위해 Khronos Vulkan 렌더링 및 컴퓨트 API를 활용할 수 있습니다.

대부분의 경우 이 함수를 직접 호출하지 않고 Psychtoolbox가 `PsychImaging()` 함수에서 적절하게 호출합니다. 이 함수가 제공하는 기능들을 살펴보기 전에 먼저 `help PsychImaging`에서 Vulkan과 관련된 섹션을 읽어 보시기 바랍니다!

## 명령과 의미 (Commands and their meaning)

```matlab
oldVerbosity = PsychVulkan('Verbosity' [, verbosity]);
```

- 드라이버 디버그 출력의 상세 출력 수준(`verbosity`)을 반환하고 선택적으로 설정합니다. `verbosity`는 새 상세 출력 수준입니다: `0` = 출력 없음(Silent), `1` = 오류만, `2` = 경고, `3` = 정보, `4` = 디버그, `5` 이상 = 더 높은 디버그 수준.

```matlab
isSupported = PsychVulkan('Supported');
```

- 현재 환경에서 Vulkan 렌더링 및 디스플레이 API의 사용이 원칙적으로 지원되는지 여부를 반환합니다. `1` = 지원됨, `0` = 드라이버·하드웨어·운영체제 지원 없음.

```matlab
oldFlags = PsychVulkan('OverrideFlags' [, flags]);
```

- 드라이버 디버깅 및 테스트를 위해 저수준 함수 `PsychVulkan('PerformPostWindowOpenSetup' ..., flags ...);`의 `flags` 매개변수에 대한 재정의(override) 값을 반환하고 선택적으로 설정합니다. 기본적으로 재정의 플래그는 설정되거나 사용되지 않습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/PsychVulkan.m`
