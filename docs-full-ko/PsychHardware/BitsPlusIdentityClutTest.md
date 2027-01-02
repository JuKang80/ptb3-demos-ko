# BitsPlusIdentityClutTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusIdentityClutTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusIdentityClutTest — Bits+/Bits#·VPixx 신호 및 항등 LUT 검증 테스트](../../docs/PsychHardware/BitsPlusIdentityClutTest.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox > BitsPlusTests

프레임버퍼(framebuffer)에서 CRS Bits+/Bits# 장치 또는 VPixx Inc.의 DataPixx/ViewPixx/ProPixx 장치 및 이와 유사한 CRS·VPixx 제품으로 전달되는 신호 전송을 테스트합니다.

CRS 장치의 T-Lock 메커니즘과 VPixx 장치의 PSYNC 메커니즘이 올바르게 동작하는지, GPU에 항등 감마 테이블(identity gamma table)이 정상적으로 로드되는지, 그리고 디더링(dithering) 하드웨어가 DVI 스트림에 악영향을 주지 않는지 검증합니다. 이 테스트는 Bits+/Bits#의 Mono++ 모드 또는 DataPixx, ViewPixx, ProPixx의 M16 모드를 대상으로 합니다. 최소 OpenGL-2.1 이상을 지원하여 이러한 모드를 사용할 수 있는 최신 그래픽 카드가 필요합니다.

Bits++ 또는 L48 CLUT 디스플레이 모드만 구동할 수 있는 구형 그래픽 하드웨어를 사용 중이거나, Bits++ 모드로 전환된 구형 CRS Bits+ 장치를 Mono++ 모드로 바꾸는 번거로움을 피하고 싶다면, 이 테스트 스크립트로 Bits++ 모드 또는 L48 CLUT 모드에 대한 다소 제한된 테스트도 수행할 수 있습니다. 이 더 간단한 테스트 모드를 사용하려면 선택적 매개변수 `'useclutmodeonly'`를 `1`로 설정하십시오.

안내(Disclaimer): 이 테스트는 오직 Microsoft, Apple, AMD, NVidia의 그래픽 드라이버와 운영체제에 존재하는 수많은 심각하고 당혹스러운 버그 때문에 만들어졌습니다. 여기서 진단되는 모든 문제는 Bits+ 장치나 유사 장치의 결함도 아니고 Psychtoolbox의 버그도 아닙니다. 따라서 안타깝게도 이러한 문제는 대부분 Psychtoolbox 측의 통제 범위를 벗어나 있으며, 해당 대기업들의 조악한 완성도와 불충분한 품질 관리로 인한 문제를 우회하도록 도울 수 있는 방법은 제한적입니다.

### 사용법 (Usage)

```matlab
BitsPlusIdentityClutTest([whichScreen=max][, usedpixx=0][, winrect=[]][, useclutmodeonly=0][, useVulkan=0]);
```

### 테스트 방법 (How to test)

- 적절한 펌웨어를 업로드하여 Bits+ 장치가 Mono++ 모드로 전환되어 있는지 확인하십시오. 또는 DataPixx/ViewPixx/ProPixx나 CRS Bits#의 DVI 케이블과 USB 케이블이 모두 연결되어 있는지 확인하십시오. 대신 CRS 장치의 Bits++ 모드나 VPixx 장치의 L48 모드로 테스트하려면 `'useclutmodeonly'`를 `1`로 설정하십시오. `useclutmodeonly = 1`인 경우에는 3단계로 바로 넘어가십시오.
- `BitsPlusImagingPipelineTest` 스크립트를 실행하여 그래픽 카드가 Bits+/Bits# 또는 DataPixx/ViewPixx/ProPixx용으로 올바른 형식의 이미지를 프레임버퍼에 생성할 수 있는지 검증하십시오.
- 필요에 따라 `screenid`를 전달해 이 스크립트를 실행하십시오. 기본값으로 다중 디스플레이 환경의 보조 디스플레이 또는 노트북의 외부 디스플레이를 테스트합니다. DataPixx 또는 유사 장치인 경우 선택적 플래그 `'usedpixx'`를 `1`로 설정하십시오. Mono++ 또는 M16 모드 대신 Bits++ 또는 L48 모드로 테스트하려면 `'useclutmodeonly'` 플래그를 `1`로 설정하십시오.

`'useVulkan'`의 기본값은 `0`입니다. `1`로 설정하면 표준 OpenGL 백엔드 대신 Vulkan 디스플레이 백엔드를 사용합니다.

모든 것이 정상적으로 동작하면 화면에 보이는 내용이 화면에 표시되는 파란색 안내 문구의 설명과 일치해야 합니다.

운영체제와 그래픽 드라이버의 버그로 인해 잘못된 감마 LUT가 GPU에 업로드된 경우, `SPACE` 키를 반복해서 눌러 여러 대안 LUT 사이를 전환하며 화면 표시가 나아지는지 확인할 수 있습니다. 정상 동작하는 설정을 찾았다면 `'s'` 키를 눌러 해당 구성을 저장할 수 있으며, 이후 Psychtoolbox는 모든 실험 스크립트 세션에서 이 설정을 사용합니다.

테스트 성공 여부와 관계없이 `ESCape` 키를 눌러 테스트를 종료할 수 있습니다. 종료 시 테스트 결과를 성공으로 평가할지 실패로 평가할지 묻고, 입력된 피드백을 이후 동작에 활용합니다.

부분적 성공이 발생할 수도 있습니다. 화면이 안내 텍스트의 설명과 대체로 비슷하게 동작하지만, 화면 상단의 T-Lock 색상 코드 라인이 불규칙하게 나타났다 사라지며 깜빡이는(flickering) 경우입니다. 또한 수평 빨간색 그라데이션이 부드럽게 이동하거나 `"COLORFUL"` 단어가 규칙적으로 순환하는 대신, 초당 몇 번 또는 몇 초에 한 번꼴로 불규칙하게 뚝뚝 끊기며 갱신되는 애니메이션이 보일 수 있습니다. 화면 위에 무작위 알록달록한 반점(speckles)이 겹쳐 보이거나, 회색 배경 이미지와 회전하는 회색 그라데이션 패치가 전혀 보이지 않을 수도 있습니다. 이러한 경우에는 GPU에 업로드된 LUT 자체는 올바르더라도 심각한 그래픽 드라이버 또는 운영체제 버그로 인해 GPU가 비디오 스트림에 공간적 또는 시간적 디더링(spatial or temporal dithering)을 적용하고 있을 가능성이 높습니다. 이는 디스플레이 장치를 혼란시켜 무작위 아티팩트와 T-Lock 또는 PSYNC 메커니즘 실패를 유발하며, 잘못되거나 부정확한 색상 또는 휘도 값이 표시되게 만듭니다.

또한 케이블 배선과 연결 상태를 다시 한번 점검하여 연결 문제나 기타 결함이 없는지 확인해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusTests/BitsPlusIdentityClutTest.m`
