# Datapixx('SetAudioVolume') — 오디오 재생 볼륨 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetAudioVolume
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetAudioVolume', volume [, source=0]);`

오디오 재생 볼륨을 설정해요. `volume`은 열이 두 개이거나 한 개일 수 있어요. 열이 두 개면 첫 열은 Datapixx Audio Out 3.5mm 스테레오 잭의 볼륨, 둘째 열은 Datapixx 내부 스피커의 볼륨을 지정해요. 한 열이면 스테레오 잭과 내부 스피커 모두의 볼륨을 설정해요.

`volume` 인자는 행도 두 개이거나 한 개일 수 있어요. 행이 두 개면 첫 행은 왼쪽 귀 채널, 둘째 행은 오른쪽 귀 채널의 볼륨을 지정해요. 한 행이면 왼쪽과 오른쪽 귀 모두의 볼륨을 설정해요.

`source` 인자는 0 또는 1이에요. 기본값 0은 코드에서 직접 볼륨을 바꿔요. `source`를 1로 설정하면 DATAPixx가 오디오 파형의 볼륨을 implify해요.

[역주] 원문은 증폭한다는 뜻으로 보이는 `amplify`를 `implify`로 적었고, 앞 문장 끝 `code.If`처럼 마침표 뒤 공백도 빠져 있어요.

스피커를 음소거하려면 `source`를 0으로 설정한 채 음소거해야 해요.

같이 보기: `InitAudio`, `WriteAudioBuffer`, `StartAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
