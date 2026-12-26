# AdditiveBlendingForLinearSuperpositionTutorial — 선형 중첩을 위한 가산 블렌딩 튜토리얼

- 원문: https://psychtoolbox.org/docs/AdditiveBlendingForLinearSuperpositionTutorial
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `AdditiveBlendingForLinearSuperpositionTutorial([outputdevice='None'][, overlay=1][, colorclut=0][, doGainCorrection=0][, useVulkan=0]);`예요. 소속 폴더는 PsychDemos 아래 PsychTutorials예요.

부동소수점 텍스처와 소스 가중 가산 알파 블렌딩을 함께 써서 이미지 조각의 선형 중첩, 여기서는 겹친 격자 두 개를 만드는 법을 보여 줘요. 가산 알파 블렌딩 덕분에 두 격자는 휘도값의 픽셀 단위 덧셈·뺄셈으로 수학적으로 올바르게 겹쳐요. 최신 하드웨어에서는 32비트 부동소수점 프레임버퍼를 써서 모든 계산과 최종 자극에서 실효 23비트 정밀도를 얻고, 이는 현존하는 어떤 표시 장치보다 높아요. NVidia Geforce 8800이나 ATI Radeon HD2000보다 오래된 하드웨어에서는 32 bpc 부동소수점 정밀도의 알파 블렌딩이 지원되지 않아 16 bpc 부동소수점 정밀도를 골라 실효 정밀도가 11비트가 되지만, 최종 감마 보정은 23비트 정밀도로 이뤄져요.

이 데모는 표준 8비트보다 높은 휘도 정밀도를 내는 고밀도 표시 출력 장치, 즉 표시 확장 장치·그래픽 카드·표시 모드 지원도 보여 줘요. 기본값은 표준 그래픽 카드의 8비트 프레임버퍼예요. 첫 번째 선택 인자 `outputdevice`로 PTB가 지원하는 장치를 고를 수 있어요. 값으로는 감마 보정을 끈 `NoneNoGamma`, 최대 1786단계 휘도를 내는 `PseudoGray`(비트 스틸링), `Native10Bit`, 약 11 bpc의 `Native11Bit`(빨강 11비트·초록 11비트·파랑 10비트), Linux Vulkan 백엔드에서 AMD GPU의 최대 16 bpc인 `Native16Bit`, 16비트 부동소수점(약 11비트 선형)인 `Native16BitFloat`, Xiangrui Li 등의 `VideoSwitcher`와 보정 룩업 테이블을 쓰는 `VideoSwitcherCalibrated`, Pelli & Zhang 방식 비디오 감쇠기용 `Attenuator`가 있어요. Cambridge Research Systems Bits++ 상자의 14비트 모노 출력 `Mono++`와 색 성분당 14비트인 `Color++`, VPixx Technologies DataPixx 상자의 16비트 모노 출력 `M16`과 색 성분당 16비트인 `C48`, 실험적인 이중 파이프라인 HDR 출력 `DualPipeHDR`도 지원해요. `Mono++`와 `M16`은 두 번째 인자 `overlay`가 1(기본값)이면 색 인덱스 오버레이를 함께 써요.

세 번째 인자 `colorclut`를 주면 색 룩업 테이블 기반 색 보정·매핑을 써요. 0이 아닌 숫자는 서로 다른 CLUT를 고르며, 자세한 설명은 코드를 보라고 안내해요. 네 번째 인자 `doGainCorrection`이 1이면 표시 픽셀별 게인 보정, 즉 비네팅 보정을 보여 주는데, 게인은 화면 왼쪽 경계에서 오른쪽 경계로 갈수록 선형으로 커져요. 다섯 번째 인자 `useVulkan`이 1이면 표준 OpenGL 백엔드 대신 Vulkan 표시 백엔드를 쓰려고 시도해요. Linux에서 AMD 그래픽의 `Native16Bit`나 `Native16BitFloat` 모드를 쓰려면 `useVulkan`을 1로 설정해야 해요.

화면 중앙에 겹친 사인파 격자 두 개가 나와요. 위·아래 커서 키로 두 번째 격자를 서브픽셀 단위로 위아래로 옮기고, 왼쪽·오른쪽 커서 키로 대비를 바꿔요. 마우스로 두 번째 격자를 움직이고 마우스 버튼으로 시계 방향·반시계 방향으로 회전시켜요. `i`와 `d` 키는 감마 보정 알고리즘의 인코딩 감마 계수를 바꿔요. ESCape 키로 데모를 끝내면 실제로는 몇 초간 벤치마크를 돌려 그래픽 카드의 자극 변환 속도를 재요. `VideoSwitcher` 모드에서는 트리거 신호를 만드는 법을 보여 주려고 세로로 움직이는 녹색 동기선도 그려요.

이미징 파이프라인(GLSL 셰이더와 부동소수점 프레임버퍼)을 지원하는 하드웨어가 필요해요. ATI Radeon X1000 이상, Geforce 6000 이상, DirectX10 하드웨어인 Radeon HD 시리즈와 NVidia Geforce 8/9 시리즈 이상에서 잘 작동한다고 해요.

[역주] 원문은 `NVidia`, `gpus`, `ESC ape`(ESCape가 끊긴 표기)로 적고, `Color++`와 `C48` 설명은 `User 14 bits`·`User 16 bits`로 시작해 Use의 오타로 보여요. `Native10Bit` 설명의 `works similar modern` 문장과 `colorclut` 설명의 `This just to demonstrate` 문장은 동사가 빠져 있어요. 2023년 기준 AMD Sea Islands 이후 GPU는 HDMI·DisplayPort로 최대 12 bpc까지 출력할 수 있고 Vega 계열까지 해당하지만, 2025년 5월 기준 현재 세대 Navi RDNA GPU에서도 되는지, Vulkan 드라이버 버그가 막는지는 원문이 미확인이라고 밝혀요.

파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/AdditiveBlendingForLinearSuperpositionTutorial.m`이에요.
