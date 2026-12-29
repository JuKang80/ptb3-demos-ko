# Screen('Resolutions') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Resolutions
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Resolutions') — 지원되는 디스플레이 설정 목록 조회](../../docs/Screen/Resolutions.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
resolutions = Screen('Resolutions', screenNumber [, outputId]);
```

화면 `"screenNumber"`와 디스플레이 출력 `"outputId"`에서 지원되는 모든 유효한 디스플레이 설정 목록을 조회합니다. 선택적 `'outputId'`를 생략하면 해당 화면의 통합 설정이 반환됩니다. 현재 `'outputId'`는 Linux에서만 적용되며 다른 운영체제에서는 무시됩니다.

지원되는 설정 조합 중 하나로 디스플레이를 설정하려면 `Screen('Resolution')` 명령을 사용할 수 있습니다.

구조체 배열 `"resolutions"`를 반환하며, 배열의 각 원소는 해상도, 색 깊이, 주사율(refresh rate)의 유효한 조합 하나를 기술하는 구조체입니다. 필드 이름은 직관적으로 이해할 수 있습니다.

특별한 이유가 없는 한, 특히 색 깊이 값 `"newPixelSize"`는 일반적으로 변경하지 말아야 한다는 점에 유의하십시오. 보통 32 bpp 또는 24 bpp입니다. 16 bpp 설정은 알파 블렌딩(alpha-blending)을 비활성화하고 색상 해상도를 채널당 5비트로 크게 낮춥니다. 8 bpp 설정은 MacOS/X에서 전혀 지원되지 않으며 다른 모든 시스템에서도 아티팩트를 유발합니다. CLUT 애니메이션을 사용할 때에도 32 bpp 크기를 사용하십시오. 이 함수는 모든 MS-Windows 환경에서 동작하지 않을 수 있으며 환경에 따라 결과가 다를 수 있습니다.

Psychtoolbox의 `PsychOneLiners` 디렉터리에는 해상도 전환 작업을 단순화할 수 있는 여러 보조 함수가 포함되어 있습니다. 디스플레이 설정을 다룰 때는 저수준 `Screen` 함수보다 이러한 보조 함수를 사용하는 편이 대체로 더 편리합니다.

### 관련 항목 (See also)

[Screen('Resolution')](Resolution.md)
