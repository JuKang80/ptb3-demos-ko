# BitsPlusIdentityClutTest — Bits+/Bits#·VPixx 신호 전송 테스트

- 원문: https://psychtoolbox.org/docs/BitsPlusIdentityClutTest
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (사용법·테스트 절차·부분 성공 증상 포함)

프레임버퍼에서 CRS Bits+/Bits# 장치나 VPixx DataPixx/ViewPixx/Propixx 및 비슷한 CRS·VPixx 제품으로 신호가 제대로 전달되는지 테스트해요. CRS 장치의 T-Lock 메커니즘과 VPixx 장치의 PSYNC 메커니즘, GPU에 항등(identity) 감마 테이블이 제대로 실리는지, 디더링 하드웨어가 DVI 스트림을 나쁘게 간섭하지 않는지를 봐요. Bits+/Bits#의 Mono++ 모드나 DataPixx·ViewPixx·ProPixx의 M16 모드용이며, 최소 OpenGL-2.1을 지원하는 현대 그래픽 카드가 필요해요.

구형 그래픽 하드웨어라 Bits++나 L48 clut 표시 모드만 구동할 수 있거나, 구형 CRS Bits+를 Bits++ 모드로 둔 채 Mono++로 바꾸기 번거로우면, 선택 인자 `useclutmodeonly`를 1로 설정해 조금 제한된 테스트를 Bits++ 모드나 L48 clut 모드로 할 수 있어요.

원문은 이 테스트가 Microsoft·Apple·AMD·NVidia 그래픽 드라이버와 운영체제의 심각하고 "embarassing"한 버그 때문에 존재한다고 적어요.
[역주] embarrassing의 오타예요. 진단되는 문제는 Bits+ 장치나 Psychtoolbox의 결함이 아니며 대부분 통제 밖이라 우회 방법이 제한적이라고 해요.

```matlab
BitsPlusIdentityClutTest([whichScreen=max][, usedpixx=0][, winrect=[]][, useclutmodeonly=0][, useVulkan=0]);
```

## 테스트 방법

1. Bits+ 박스가 알맞은 펌웨어를 올려 Mono++ 모드로 바뀌었는지 확인해요. 또는 DataPixx/ViewPixx/ProPixx나 CRS Bits#가 DVI 케이블과 USB 케이블 모두로 연결됐는지 확인해요. 대신 `useclutmodeonly`를 1로 설정해 CRS 장치의 Bits++ 모드나 VPixx 장치의 L48 모드로 테스트할 수도 있고, 그 경우 3단계로 건너뛰어요.
2. BitsPlusImagingPipelineTest 스크립트를 실행해 그래픽 카드가 Bits+/Bits#나 DataPixx/ViewPixx/ProPixx용으로 제대로 형식화된 이미지를 프레임버퍼에 만들 수 있는지 검증해요.
3. 이 스크립트를 실행하며 선택적으로 screenid를 넘겨요. 기본으로는 다중 디스플레이 구성의 보조 디스플레이나 노트북의 외부 디스플레이를 테스트해요. DataPixx 같은 장치에는 선택 플래그 `usedpixx`를 1로 설정하고, Mono++/M16 대신 Bits++/L48 모드로 테스트하려면 `useclutmodeonly`를 1로 설정해요.

`useVulkan` 기본값은 0이에요. 1로 설정하면 표준 OpenGL 백엔드 대신 Vulkan 표시 백엔드를 써요.

전부 동작하면 화면에 보이는 것이 표시된 파란 글씨 설명과 맞아야 해요. 운영체제·그래픽 드라이버 버그로 잘못된 감마 lut가 GPU에 올라가면 SPACE 키를 반복해 눌러 다른 대안 lut들을 번갈아 보며 표시가 나아지는지 확인할 수 있어요. 동작하는 설정을 찾으면 `s` 키를 눌러 저장하고, Psychtoolbox는 이후 모든 실험 스크립트 세션에서 이 설정을 써요.

성공 여부와 상관없이 ESCape 키를 눌러 테스트를 종료할 수 있어요. 원문은 "successfull"이라고 적어요.
[역주] successful의 오타예요. 그러면 결과를 성공으로 보는지 실패로 보는지 묻고 그 피드백을 이후 동작에 써요.

부분 성공도 있을 수 있어요. 표시는 글씨 설명과 대략 맞지만, 화면 위쪽 T-Lock 색상 코드 줄이 불규칙하게 나타났다 사라지며 깜빡이고, 표류하는 가로 빨간 그라디언트의 매끄러운 애니메이션이나 "COLORFUL" 단어의 규칙적 순환 대신 초당 몇 번, 심지어 몇 초에 한 번이나 매우 불규칙한 간격으로만 갱신되는 끊기고 불규칙하며 튀는 애니메이션이 보여요. 무작위 색색 얼룩이 덮이거나 회색 배경 이미지와 회색 회전 그라디언트 패치가 아예 안 보일 수도 있어요. 이 경우 GPU에 올라간 lut는 맞을 수 있지만, 심각한 그래픽 드라이버나 운영체제 버그 때문에 GPU가 비디오 스트림에 공간·시간 디더링을 적용해 표시 장치를 혼란시키고 무작위 아티팩트와 T-Lock·PSYNC 메커니즘 실패, 잘못되거나 부정확한 색·휘도 값을 일으켜요.

케이블과 연결도 다시 확인해 연결 문제와 다른 결함을 배제하라고 해요.
