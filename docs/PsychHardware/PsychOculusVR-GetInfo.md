# PsychOculusVR('GetInfo') — HMD 정보 구조체

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`info = PsychOculusVR('GetInfo', hmd);`

HMD `hmd`의 정보를 담은 구조체 `info`를 반환해요. 장기적으로 보장되는 필드는 `handle`(드라이버 내부 핸들), `driver`(실제 드라이버 함수 핸들, 예: `@PsychOculusVR`), `type`(장치 종류·벤더, 예: 'Oculus'), `modelName`(모델 이름, 예: 'Rift DK2'), `separateEyePosesSupported`예요. 마지막 필드는 `PsychOculusVR('GetEyePose')`를 쓰면 VR 경험 품질이 좋아지면 1, 개선이 기대되지 않아 처리 시간을 아끼려면 생략해도 되면 0이며, Rift DK1·DK2에서는 빠른 머리 움직임에서 품질이 좋아져 항상 1이에요. 구조체에 다른 필드가 더 있을 수 있지만 예고 없이 사라지거나 형식·의미가 바뀔 수 있고, 자세한 필드는 `help PsychVRHMD`를 보라고 해요.
