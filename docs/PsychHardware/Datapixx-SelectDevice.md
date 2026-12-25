# Datapixx('SelectDevice') — 대상 VPixx 장치 선택

- 원문: https://psychtoolbox.org/docs/Datapixx-SelectDevice
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (deviceType 값 전부)

`selectedDevice = Datapixx('SelectDevice' [, deviceType=-1] [, deviceName])` — 이후 작업 대상이 될 특정 VPixx 하드웨어 장치를 골라요.

실험 시스템에 VPixx 하드웨어 장치가 여러 개 있으면(예: PROPixx와 PROPixx Controller) 이 명령으로 이후 작업이 어느 장치를 대상으로 할지 지정해요. 원문은 이 예시 괄호를 닫지 않은 채 문장을 이어가요.
[역주] "(eg: a PROPixx and a PROPixx Controller," 뒤에 닫는 괄호가 없어요.

deviceType 값은 이래요.

- -1: 라이브러리가 적절한 장치로 자동 동작을 시도해요(기본값).
- 1: DATAPixx CRT 드라이버로 동작해요.
- 2: VIEWPixx로 동작해요.
- 3: PROPixx Controller로 동작해요.
- 4: PROPixx Projector로 동작해요.
- 5: DATAPixx2로 동작해요.
- 6: TRACKPixx로 동작해요.

같은 종류 장치가 여러 개 있으면 deviceName으로 특정 이름이 붙은 장치를 대상으로 지정할 수 있어요. 개별 장치에 고유 이름을 붙이는 방법은 support@vpixx.com에 문의하라고 해요.

같이 보기: Open.
