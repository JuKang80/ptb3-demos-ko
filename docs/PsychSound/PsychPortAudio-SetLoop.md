# PsychPortAudio('SetLoop') — 재생 구간 제한

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-SetLoop
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PsychPortAudio('SetLoop', pahandle[, startSample=0][, endSample=max][, UnitIsSeconds=0]);
```

오디오 장치 `pahandle`의 현재 재생 버퍼에서 실제로 재생할 샘플 구간을 제한해요. 장치가 열려 있고 `FillBuffer`로 사운드 버퍼가 만들어져 있어야 이 설정이 적용돼요. 스트리밍이 아닌 `FillBuffer`를 호출할 때마다 이 설정은 초기화돼요.

`startSample`은 처음 재생할 샘플로 기본값은 0, 즉 버퍼의 맨 처음이에요. `endSample`은 마지막으로 재생할 샘플로 기본값은 버퍼 끝이에요. 그래서 `pahandle`만 넘기고 호출하면 재생 구간이 버퍼 전체로 초기화돼요.

재생이 진행 중일 때 구간을 바꾸는 것도 가능하긴 하지만, 소리에 끊김이나 잡음이 생길 수 있어 권장하지 않아요.

기본적으로 `startSample`과 `endSample`은 샘플 단위예요. 선택 플래그 `UnitIsSeconds`를 0이 아닌 값으로 설정하면 구간을 초 단위로 해석해요.

## 같이 보기
FillBuffer, Start, Stop, RescheduleStart
