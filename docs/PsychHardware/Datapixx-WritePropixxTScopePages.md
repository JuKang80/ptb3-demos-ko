# Datapixx('WritePropixxTScopePages') — T-Scope 이미지 페이지 쓰기

- 원문: https://psychtoolbox.org/docs/Datapixx-WritePropixxTScopePages
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('WritePropixxTScopePages', pageIndex, pageData);`

[역주] Datapixx 개요 페이지의 사용법에는 `pageData, pageIndex [, nPages=1]` 순서로 적혀 있어 단독 페이지 구문과 인자 순서·개수가 달라요. 어느 쪽이 실제 구현과 맞는지는 미확인이라 단독 페이지 구문을 기준으로 옮겼어요.

T-Scope 이미지 1장 이상을 PROPixx RAM에 내려받는 명령이에요. T-Scope 이미지 한 장은 1920 × 1080비트 = 2,073,600비트 = 259,200바이트예요. 이미지는 리틀 엔디언(little-endian)으로 저장돼서, 0번 바이트의 0번 비트가 왼쪽 위 픽셀을 제어해요.

T-Scope 영상에 쓸 수 있는 최대 페이지 수는 PROPixx RAM 용량에 달렸어요. 현재 PROPixx에는 RAM이 2GB 들어 있고, 위쪽 32MB가 예약돼 있어 T-Scope에는 2016MB가 남아요. T-Scope 페이지는 PROPixx 안에 256kB 경계에 맞춰 저장되므로 최대 8064페이지를 쓸 수 있어요.

- `pageIndex`: 쓰기를 시작할 위치예요(범위 1–8064).
- `pageData`: 쓸 데이터를 담은 unsigned char 배열이에요. 크기는 259,200바이트의 정수 배여야 하고, 그 크기가 쓸 페이지 수를 정해요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`
