# VRHMDDemo — VR HMD 가장 기본적인 사용 데모

- 원문: https://psychtoolbox.org/docs/VRHMDDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`VRHMDDemo([stereoscopic=1][, checkerboard=0][, withGazeTracking=0][, deviceindex=0])`

Oculus VR Rift DK2 같은 VR HMD의 가장 기본적인 설정을 위한 아주 기본적인 PsychDemos 데모예요. 처음 연결된 HMD를 모노 또는 입체 디스플레이로 쓰는 데 필요한 절대 최소 단계, 즉 코드 한 줄을 보여 줘요.

`stereoscopic`을 1(기본값)로 설정하면 HMD를 입체 디스플레이로 설정해요. 0 설정은 모노 디스플레이로 설정해요. `checkerboard`를 1로 설정하면 일반 테스트 이미지 대신 체커보드 패턴을 그려요.

선택 파라미터 `withGazeTracking`을 주고 0이 아니면, 시선 추적을 지원하는 VR HMD에서 눈 시선 추적의 기본 테스트를 활성화해요. 이 기능은 적어도 v3.0.19.1 기준으로는 아직 공식 Psychtoolbox 릴리스에서 쓸 수 없고, 이 데모에서 쓰는 api는 매우 실험적이며 하위 호환되지 않는 변경이 있을 수 있어요.

`deviceindex`를 주면 그 인덱스의 HMD를 골라요. 그렇지 않으면 첫 HMD(deviceindex 0)가 선택돼요.

데모는 정적인 단순 2D 이미지 하나, 또는 입체 모드에서는 이미지 쌍을 렌더링한 뒤 키가 눌릴 때까지 루프로 표시해요.

파일 위치는 `Psychtoolbox/PsychDemos/VRHMDDemo.m`이에요.

[역주] 원문의 "checkboard"는 checkerboard의 오타로 보이고, "api"는 소문자 표기예요.
