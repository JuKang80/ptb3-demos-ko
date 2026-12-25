# Datapixx('RegWrVideoSync') — 다음 수직 동기 펄스에서 레지스터 캐시 쓰기

- 원문: https://psychtoolbox.org/docs/Datapixx-RegWrVideoSync
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('RegWrVideoSync');`

다음 비디오 수직 동기 펄스의 앞부분(leading edge)에서 로컬 레지스터 캐시의 변경을 Datapixx에 쓰는 명령이에요. 비디오 프레임 시작에 마이크로초 단위로 동기화해 Datapixx 레지스터를 쓰는 좋은 방법이에요. Datapixx의 Set* 함수는 모두 호스트의 로컬 레지스터 캐시에 빠르게 쓰고, Get* 함수는 모두 이 로컬 레지스터 캐시에서 빠르게 읽어요. `RegWrVideoSync`는 캐시된 레지스터 변경을 USB로 Datapixx에 다시 쓰는데, 캐시 되쓰기 USB 메시지는 즉시 전송되고 이 함수는 빨리 반환하지만 Datapixx 자체는 다음 수직 동기 펄스까지 기다렸다가 레지스터를 써요.

이 호출 뒤에 `Screen('Flip', win)` 명령을 붙이면 레지스터 쓰기를 새 비디오 이미지 제시와 동기화할 수 있어요. 다만 `Screen('Flip', win, when)` 형태를 쓰면 새 비디오 이미지가 레지스터 캐시가 쓰인 뒤 여러 프레임 늦어질 수 있다는 점에 주의하세요. 예시는 DatapixxDacSyncDemo.m과 DatapixxAdcAcquireDemo.m을 보세요.

같이 보기: `RegWr`, `RegWrRdVideoSync`, `RegWrPixelSync`
