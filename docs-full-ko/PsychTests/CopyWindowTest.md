# CopyWindowTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CopyWindowTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CopyWindowTest — Screen('CopyWindow') 경로별 정확성 테스트](../../docs/PsychTests/CopyWindowTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
CopyWindowTest([uselegacy=0][, sf=1][, sd=1])
```

`Screen('CopyWindow')`의 여러 경로에 대한 기본 정확성 테스트입니다.

한 윈도우에서 작은 사각형 영역을 다른 윈도우로 복사합니다. 각 소스 영역은 5x5 행렬 형태로 25번 복사/복제됩니다.

테스트되는 경로는 다음과 같습니다:

- `Offscreen -> Onscreen`: 가장 자주 사용되며 가장 빠른 경로입니다.
- `Offscreen -> Offscreen`: 한 오프스크린 윈도우에서 다른 오프스크린 윈도우로 복사합니다.
- `Onscreen -> Onscreen`: 온스크린 윈도우의 한 영역에서 다른 영역으로 복사합니다.
- `Onscreen -> Offscreen`: 온스크린 윈도우의 한 영역에서 오프스크린 윈도우로 복사합니다.

현재 `CopyWindow` 구현에는 몇 가지 제약 사항이 있습니다:

- 하나의 오프스크린 윈도우에서 *같은* 오프스크린 윈도우로는 복사할 수 없습니다.
- 하나의 온스크린 윈도우에서 *다른* 온스크린 윈도우로는 복사할 수 없습니다.
- `Onscreen -> Offscreen` 복사에서는 `sourceRect`와 `targetRect`의 크기가 일치해야 합니다.

선택적 `[copyMode]` 인자는 허용되지만 무시됩니다.

이 테스트의 결과는 육안 검사와 상식적 판단으로 확인해야 합니다.

2012년부터 Psychtoolbox는 이전의 구형 레거시 경로 대신 이미징 파이프라인의 고속 오프스크린 윈도우 지원을 기본으로 사용합니다. 구형 경로는 덜 견고하고 느리며 유연성이 떨어지고 기능도 더 제한적이었습니다(예: 부동소수점 프레임버퍼, 멀티샘플 안티앨리어싱, 또는 정확한 가림 테스트가 있는 3D 렌더링 미지원). 레거시 경로는 그래픽 카드 + 드라이버가 고속 오프스크린 윈도우를 지원하지 않거나, `Screen('Preference', 'ConserveVRAM', 2^24);`처럼 `ConserveVRAM` 설정에 플래그 `2^24`를 포함해 수동으로 레거시 경로 사용을 강제할 때만 활성화됩니다.

`"help ConserveVRAMSettings"`의 `"kPsychDontAutoEnableImagingPipeline"` 섹션을 참고하십시오.

레거시 경로를 사용할 합리적인 유일한 이유는 그래픽 드라이버에 고속 오프스크린 윈도우 처리 버그가 있고 드라이버 업데이트로도 문제가 해결되지 않는 경우입니다. 이 `CopyWindowTest()` 스크립트는 그러한 버그를 드러내는 역할을 합니다. 또한 선택적 플래그 `'uselegacy'`를 `1`로 설정하여 레거시 경로를 테스트하는 데에도 사용할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/CopyWindowTest.m`
