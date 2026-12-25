# Datapixx('SetPropixxTScopeSchedule') — T-Scope 재생 스케줄 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeSchedule
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetPropixxTScopeSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, startPage=1] [, nPages=maxScheduleFrames]);`

[역주] Datapixx 개요 페이지의 사용법에는 `startPage` 기본값이 0으로 적혀 있어 단독 페이지의 1과 달라요. 어느 쪽이 실제 구현과 맞는지는 미확인이라 단독 페이지 구문을 기준으로 옮겼어요.

PROPixx에서 T-Scope 이미지 시퀀스를 재생할 스케줄을 설정하는 명령이에요.

- `scheduleOnset`: 스케줄이 시작된 뒤 T-Scope의 두 번째 페이지가 커버 페이지를 교체하기까지의 원하는 지연이에요(배정밀도 초 단위).
- `scheduleRate`: 이어지는 T-Scope 페이지가 제시되는 속도예요. 형식이 두 가지라 숫자 하나로 주거나 원소 2개짜리 배열로 줄 수 있어요. 숫자 하나면 정수 페이지/초를 뜻해요. 원소 2개짜리 배열이면 첫 원소가 속도, 둘째 원소가 속도의 단위예요. 단위가 1이면 정수 페이지/초, 2이면 DVI 입력으로 받는 정수 페이지/비디오 프레임, 3이면 배정밀도 초/페이지(프레임 주기)로 해석해요. 어떤 형식을 골라도 결과 프레임 속도는 10kHz를 넘을 수 없어요.
- `maxScheduleFrames`: T-Scope 애니메이션 길이를 아는지에 따라 모드가 두 가지예요. 길이를 알면(예: 1000프레임) 그 값을 그대로 넘기세요. 이 모드에서는 `StartPropixxTScopeSchedule`로 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 끝나요. 길이를 미리 모르면 0을 넘기세요. 이 모드에서는 `StopPropixxTScopeSchedule`로 수동으로 멈출 때까지 재생이 계속돼요.
- `startPage`: 이미지 데이터를 담는 PROPixx RAM 버퍼의 시작 위치예요. 이 첫 페이지를 "커버 페이지"라고 부르고, `EnablePropixxTScopePrepRequest`를 호출하면 처음 표시돼요. `StartPropixxTScopeSchedule`를 호출하기 전에 `WritePropixxTScopePages`로 이 주소에 이미지를 내려받으세요.
- `nPages`: 이 시퀀스에 쓸 PROPixx RAM 안 이미지 프레임 수예요. 스케줄이 `nPages`보다 많은 페이지를 요청하면 커버 페이지 다음 페이지로 자동으로 되돌아가서 주기적인 자극이 돼요. 많은 응용에서는 고정된 페이지 블록을 한 번 통과하는 것으로 자극 전체가 표현돼요. 그런 경우 `nPages`는 기본값인 `maxScheduleFrames`로 두면 돼요.

`StartPropixxTScopeSchedule`를 호출할 때마다 그 앞에 `SetPropixxTScopeSchedule` 호출이 있어야 해요. 즉 `StartPropixxTScopeSchedule`를 여러 번 호출하면 각각에 대응하는 `SetPropixxTScopeSchedule` 호출이 따로 필요해요.

[역주] 원문은 "preceeded"로 적혀 있어요. 바른 철자는 "preceded"예요.

스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현돼요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `WritePropixxTScopePages`, `StartPropixxTScopeSchedule`
