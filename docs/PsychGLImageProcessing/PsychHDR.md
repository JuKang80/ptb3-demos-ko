# PsychHDR — HDR(고동적범위) 디스플레이 출력 설정 및 런타임 제어

> 📘 원문 번역본: [PsychHDR — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/PsychHDR.md)

`PsychImaging('AddTask', 'General', 'EnableHDR')`로 활성화한 HDR-10 디스플레이 출력의 지원 여부 확인, 디스플레이 HDR 속성 조회, 메타데이터 갱신, 로컬 디밍 제어를 수행합니다.

## 자주 쓰는 예시

```matlab
if PsychHDR('Supported')
    hdrProps = PsychHDR('GetHDRProperties', win);
    % CTA-861-3 / SMPTE 2086 정적 HDR 메타데이터(Type 0) 갱신
    oldMeta = PsychHDR('HDRMetadata', win, 0, maxFALL, maxCLL, minLum, maxLum, colorGamut);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 하위 명령 (`'Supported'`, `'Verbosity'`, `'GetHDRProperties'`, `'HDRMetadata'`, `'HDRLocalDimming'`) | 생략 불가 |
| `window` | HDR이 활성화된 온스크린 창 핸들 (`'GetHDRProperties'`, `'HDRMetadata'`, `'HDRLocalDimming'`에서 필수) | — |
| `metadataType` / `newHdrMetadata` | `'HDRMetadata'` 형식 (`0`: Static HDR metadata type 1) 또는 수정한 메타데이터 구조체 | 현재 메타데이터 조회 |
| `maxFrameAverageLightLevel`, `maxContentLightLevel`, `minLuminance`, `maxLuminance`, `colorGamut` | 콘텐츠 최대 평균/피크 휘도(nits), 마스터링 디스플레이 최소/최대 휘도(nits), `2×4` CIE-1931 색역 행렬 | 기존 값 유지 |
| `localDimmingEnable` | `'HDRLocalDimming'`에서 로컬 백라이트 디밍 활성 여부 (`0`/`1`) | 현재 설정 조회 |

## 주의할 점

- OpenGL–Vulkan 상호운용과 HDR-10을 지원하는 GPU·드라이버·OS 조합(최신 Windows 10+ 또는 Linux `amdvlk` 환경 권장)이 필요하며, macOS HDR 지원은 알파 수준의 실험적 기능으로 정밀도와 타이밍이 신뢰하기 어렵습니다.
- 기본 HDR 초기화는 직접 호출하지 않고 `PsychImaging('AddTask', 'General', 'EnableHDR')`로 수행하며, `'HDRMetadata'` 변경값은 다음 `Screen('Flip')`부터 디스플레이로 전송됩니다.
- `'HDRLocalDimming'`은 `VK_AMD_display_native_hdr` 확장을 지원하는 일부 Windows AMD FreeSync2 HDR 모니터에서만 동작하며, 모니터가 설정을 무시해도 드라이버가 감지하지 못하므로 모니터 자체 메뉴 제어가 더 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHDR](https://psychtoolbox.org/docs/PsychHDR) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [PsychVulkan](PsychVulkan.md), [SimpleHDRDemo](../PsychDemos/SimpleHDRDemo.md), [HDRViewer](../PsychDemos/HDRViewer.md)</sub>
