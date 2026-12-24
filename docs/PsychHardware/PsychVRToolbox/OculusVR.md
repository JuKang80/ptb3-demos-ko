# OculusVR — Oculus VR 제품 드라이버 설정법

- 원문: https://psychtoolbox.org/docs/OculusVR
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

Oculus VR 제품용 드라이버를 설정하는 방법을 안내하는 문서예요. Psychtoolbox는 Oculus VR LLC의 VR 헤드마운트 디스플레이(HMD)와 일부 다른 하드웨어를 지원해요.

## 모델별 드라이버

- Windows의 Oculus Rift CV-1 이후 모델과 Oculus Touch 컨트롤러 등 Oculus SDK·런타임 v1.16 이후가 지원하는 하드웨어는 PsychOculusVR1 드라이버로 써요. 64비트 Windows 7 이후, 64비트 Intel 호환 프로세서, AMD·NVidia 그래픽 카드에서 동작이 확인됐고, 최신 안정 버전 Windows 10이 권장돼요. Oculus VR 런타임 v1.16 이후가 설치·설정돼 있어야 해요.
- Linux의 Rift CV1은 PsychOpenHMDVR 드라이버(OpenHMD 이용)로 제한적인 실험 지원만 돼요. 기능과 표시 품질이 PsychOculusVR1보다 상당히 제한돼요.
- 구형 Rift DK-1·DK-2는 Linux, macOS, Windows 64비트에서 PsychOculusVR 드라이버(Oculus v0.5 SDK)로 지원돼요. 런타임 버전 0.5.0.1(-beta)이 필요하고, 그보다 이전·이후 버전에서는 동작하지 않아요. macOS·Windows용 구 런타임 다운로드 옵션은 2021년 7월 이후 없어졌다고 해요.

## 디스플레이 설정

- Windows에서 구 0.5.0.1 런타임의 DK-1/DK-2는 "Extended Desktop" 모드로 동작해요.
- Linux/X11에서는 커널 4.15 이하의 일반 듀얼 디스플레이 설정으로 동작하고, 그 이후 커널이나 최상의 성능·타이밍을 위해서는 Rift 디스플레이용 별도 X-Screen 설정이 권장돼요. 예제 xorg.conf가 Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs 하위 폴더에 있어요. 데스크톱 컴포지터 없이 실행하거나 끄면 성능이 더 오를 수 있어요.
- 원문 경험상 Rift DK2는 복잡한 3D VR 장면에서 Linux나 Windows가 가장 좋고, macOS는 성능이 훨씬 낮고 설정도 덜 안정적이라고 해요.

## 코드 작성 방향

Oculus Rift뿐 아니라 다른 벤더의 미래 헤드셋까지 이식 가능한 코드를 쓰려면 PsychVRHMD 드라이버 함수만 쓰는 게 좋아요. Oculus Rift 전용 기능이 필요할 때만 PsychOculusVR 드라이버를 직접 써요.

사용 전에는 Psychtoolbox/PsychDocumentation/ 폴더의 Oculus_Health_and_Safety_Warnings.pdf 건강·안전 지침을 읽으라고 해요. Rift 런타임의 "RiftConfigUtil" 설정 도구로 동공간 거리 같은 피험자 특성에 맞춰 자극 렌더링을 조정할 수 있어요.

## 데모

VRHMDDemo는 HMD를 단안 디스플레이(VRHMDDemo(0))나 입체 디스플레이(VRHMDDemo(1))로 쓰는 법을 보여줘요. ImagingStereoDemo(103), ImagingStereoMoviePlayer(moviefile, 103) 같은 입체 데모도 HMD를 지원해요. 헤드 트래킹으로 3D 자극을 탐색하는 데모로는 MorphDemo, SuperShapeDemo, VRHMDDemo1이 있고, Horde3DForPsychtoolbox 툴박스의 HordeVRHMDDemo1도 있어요.

[역주] 원문에 "neccessary" 오타가 있어요(necessary가 맞음). 또 Linux/X11 절 제목에 "Linux/11"로 적힌 부분이 있는데 X11의 오타로 보여요.
