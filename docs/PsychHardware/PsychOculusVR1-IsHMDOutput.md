# PsychOculusVR1('IsHMDOutput') — HMD 연결 비디오 출력 확인

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`isOutput = PsychOculusVR1('IsHMDOutput', hmd, scanout);`

`scanout`이 HMD `hmd`가 연결된 비디오 출력을 설명하면 1(true)을 반환해요. `scanout`은 `Screen('ConfigureDisplay', 'Scanout', screenid, outputid)`가 반환하는 구조체예요. 비디오 출력들을 확인해 HMD에 신호를 보내는 출력을 찾는 데 써요.

원문은 이 함수가 deprecated이며 아무 동작도 하지 않고, 옛 Oculus 드라이버와 `PsychVRHMD`와의 (하위) 호환성을 위해 존재할 뿐이라고 밝혀요.
