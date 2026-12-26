# PsychPortAudio('DirectInputMonitoring') — 직접 입력 모니터링 설정

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-DirectInputMonitoring
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌 (호출 구문·인자·반환값 중심, 한국어 설명·요약 재구성)

`result = PsychPortAudio('DirectInputMonitoring', pahandle, enable [, inputChannel = -1][, outputChannel = 0][, gainLevel = 0.0][, stereoPan = 0.5]);`

장치 `pahandle`의 직접 입력 모니터링(direct input monitoring) 설정을 바꿔요. 다만 원문은 이 드라이버 빌드에서는 실제로 동작하지 않고 하위 호환을 위해서만 남아 있다고 적어요.

장치가 열려 있어야 설정이 적용되고, 장치를 닫았다 열 때 설정이 유지되는지는 하드웨어에 따라 달라 믿으면 안 돼요. 이 기능은 사운드카드 입력 단자로 들어온 신호를 중간 처리 없이 출력 단자로 바로 되돌리는 하드웨어 기능이라, 입력에서 출력까지의 지연이 기술적으로 가능한 최소 수준이 돼요.

필수 인자 `enable`이 0이면 해당 `inputChannel`의 모니터링을 끄고, 1이면 `outputChannel`로 실시간 모니터링을 켜요. `inputChannel`을 생략하거나 -1로 두면 모든 입력 채널 설정을 바꾸려고 해요. `outputChannel`은 스테레오 쌍의 기준 채널 번호라 0, 2, 4처럼 짝수여야 하고, 생략하면 0이에요.

`gainLevel`은 음수면 감쇠, 양수면 증폭이에요. 게인 표기가 운영체제마다 표준화돼 있지 않아 필요한 숫자는 환경마다 다르고, 기본값 0은 0데시벨의 중립 게인을 시도해요. 하드웨어가 이 설정을 무시하거나 대략만 구현할 수 있어 결과를 직접 확인해야 해요. `stereoPan`은 0.0부터 1.0 사이에서 왼쪽과 오른쪽 채널 사이 패닝을 정하고, 기본값 0.5는 가운데예요.

반환값 `result`는 0이면 성공, 1이면 잘못된 인자 같은 오류, 2이면 운영체제·사운드 시스템·드라이버·하드웨어 조합이 이 기능을 지원하지 않음, 3이면 PortAudio 드라이버 플러그인이 지원하지 않음이에요. 원문 표기 `e.g,`는 쉼표 위치가 어긋나 보여요.
[역주] `e.g,`는 보통 `e.g.,`로 적어요. PsychPortAudio 메인 페이지의 하위 명령 목록에는 이 명령이 없어요.
