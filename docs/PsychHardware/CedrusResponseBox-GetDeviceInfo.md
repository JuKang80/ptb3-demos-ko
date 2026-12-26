# CedrusResponseBox('GetDeviceInfo') — 장치 정보 조회

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`dev = CedrusResponseBox('GetDeviceInfo', handle)`

조회한 장치 정보를 구조체 `dev`로 반환해요. `dev.Name`은 장치 이름, `dev.VersionMajor`·`dev.VersionMinor`는 펌웨어 개정 번호, `dev.productId`는 `Lumina`·`VoiceKey`·`RB response pad` 같은 장치 종류, `dev.modelId`는 `RB-530`·`RB-730`·`RB-830`·`RB-834` 같은 하위 모델, `dev.port`는 Open에 넘긴 포트 이름이에요.

타이밍 진단값도 들어 있어요. `dev.roundtriptime`은 왕복 지연 추정치의 중앙값(초), `dev.roundtripstddev`는 그 표준편차(초), `dev.rttresetdelay`는 반응시간 타이머 리셋 순서의 길이(초)예요. -1이나 0은 보통 정보를 쓸 수 없다는 뜻이고, `rttresetdelay`가 3 ms를 넘으면 측정 시간을 믿기 어려울 수 있어요.
