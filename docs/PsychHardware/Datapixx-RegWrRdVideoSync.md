# Datapixx('RegWrRdVideoSync') — 다음 수직 동기 펄스에서 쓰고 다시 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-RegWrRdVideoSync
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('RegWrRdVideoSync');`

다음 비디오 수직 동기 펄스의 앞부분(leading edge)에서 로컬 레지스터 캐시의 변경을 Datapixx에 쓴 뒤, Datapixx 레지스터 스냅샷을 로컬 캐시로 다시 읽어 오는 명령이에요. 비디오 프레임 시작에 마이크로초 단위로 동기화해 Datapixx 레지스터를 쓰고, 수직 동기 펄스가 시작된 뒤까지 프로그램 실행을 멈추는 좋은 방법이에요. Datapixx의 Set* 함수는 모두 호스트의 로컬 레지스터 캐시에 빠르게 쓰고, Get* 함수는 모두 이 로컬 레지스터 캐시에서 빠르게 읽어요. `RegWrRdVideoSync`는 캐시된 레지스터 변경을 USB로 Datapixx에 다시 쓴 뒤 Datapixx 레지스터의 새 스냅샷이 USB로 돌아오기를 기다려요. 캐시 되쓰기 USB 메시지는 즉시 전송되지만, Datapixx 자체는 다음 수직 동기 펄스까지 기다렸다가 레지스터를 써요.

`RegWrRdVideoSync`는 수직 동기 시작 뒤에 레지스터를 다시 읽어 오면 반환해요.

같이 보기: `RegWrRd`, `RegWrVideoSync`, `RegWrRdPixelSync`
