# Datapixx('RegWrRdPixelSync') — 지정 픽셀 시퀀스에서 쓰고 다시 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRdPixelSync
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`isTimeout = Datapixx('RegWrRdPixelSync', pixelSequence [, timeout=255]);`

지정한 픽셀 시퀀스가 비디오 디스플레이에 나타날 때 로컬 레지스터 캐시의 변경을 Datapixx에 쓴 뒤, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 오는 명령이에요. 비디오 프레임의 특정 위치에 마이크로초 단위로 동기화해 Datapixx 레지스터를 쓰고, 그 픽셀이 지나간 뒤까지 프로그램 실행을 멈추는 좋은 방법이에요. Datapixx의 Set* 함수는 모두 호스트의 로컬 레지스터 캐시에 빠르게 쓰고, Get* 함수는 모두 이 로컬 레지스터 캐시에서 빠르게 읽어요. `RegWrRdPixelSync`는 캐시된 레지스터 변경을 USB로 Datapixx에 다시 쓴 뒤 Datapixx 레지스터의 새 스냅샷이 USB로 돌아오기를 기다려요. 캐시 되쓰기 USB 메시지는 즉시 전송되지만, Datapixx 자체는 지정한 픽셀 시퀀스가 제시될 때까지 기다렸다가 레지스터를 써요.

- `pixelSequence`는 8비트 픽셀 값의 2차원 배열이에요. 각 열에는 시퀀스 안 픽셀 하나의 RGB 값이 들어 있어요. 시퀀스는 픽셀 1개에서 8개까지 담을 수 있고, 배열은 빨강·초록·파랑 픽셀 성분마다 한 행씩 총 3행이어야 해요. 예를 들어 `[255 0; 0 255; 0 0]`을 넘기면 빨강-초록 픽셀 쌍이 표시될 때까지 기다려요.
- 디스플레이의 감마 설정이 프레임 버퍼와 디스플레이 사이에서 픽셀 값을 바꿀 수 있다는 점에 주의하세요. 픽셀 시퀀스를 프레임 버퍼에 그렸을 때 실제로 디스플레이로 전송되는 픽셀 값을 다시 읽어 오려면 `GetVideoLine` 함수를 쓰세요. `GetVideoLine`이 반환하는 픽셀 값이 `pixelSequence`에 써야 할 값이에요.
- `timeout`은 Datapixx가 USB 트래픽 처리를 계속하기 전에 기다려야 하는 최대 비디오 프레임 수(0~65535)예요. 지정한 픽셀 시퀀스가 표시되지 않은 채 타임아웃에 닿으면 `isTimeout` 반환값이 true가 되고, `GetVideoStatus`가 반환하는 `pixelSyncTimeout` 필드도 true가 돼요.

`RegWrRdPixelSync`는 대상 픽셀 시퀀스가 지나간 뒤 레지스터를 다시 읽어 오거나 타임아웃이 일어나면 반환해요.

같이 보기: `RegWrRd`, `RegWrRdVideoSync`, `RegWrPixelSync`, `GetVideoStatus`
