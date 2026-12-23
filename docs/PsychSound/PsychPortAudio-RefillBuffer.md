# PsychPortAudio('RefillBuffer') — 재생 버퍼 일부 다시 채우기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-RefillBuffer
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PsychPortAudio('RefillBuffer', pahandle [, bufferhandle=0], bufferdata [, startIndex=0]);
```

PortAudio 오디오 장치의 오디오 데이터 재생 버퍼 일부를 다시 채워요. `pahandle`은 채울 장치의 핸들이에요.

- `bufferhandle`은 버퍼 핸들이에요. FillBuffer로 만들고 접근하는 표준 버퍼에는 0을 쓰세요.

## bufferdata 형식
- double() 또는 single() 형식 행렬이에요. 각 행이 사운드 채널 하나, 각 열이 채널별 샘플 하나예요.
- 부동소수점 값만 지원하고, 샘플은 -1.0에서 +1.0 사이여야 하며 0.0이 무음이에요.
- 의도적으로 제한적인 인터페이스예요. 최적 형식과 샘플레이트 그대로 데이터를 줘야 드라이버가 샘플레이트 변환·형식 변환·범위 검사/클리핑에 시간과 지연을 쓰지 않아요.
- 행렬 대신 PsychPortAudio('CreateBuffer', ...)로 미리 만든 오디오 버퍼의 핸들을 `bufferdata`로 넘길 수도 있어요. 같은 제약을 만족해야 하고, 내용이 표준 오디오 버퍼로 복사되므로 원본 버퍼는 지워도 안전해요.

## startIndex와 제약
- `startIndex`는 다시 채우기를 시작할 버퍼 안 첫 샘플 프레임이에요. 기본값은 버퍼 처음인 샘플 프레임 0이고, 오프셋을 주면 그 지점부터 채워요.
- RefillBuffer는 기존 버퍼 크기를 바꿀 수 없어요. 현재 버퍼 용량보다 많은 데이터는 넣을 수 없어요. 소리를 더 추가하려면 FillBuffer를 쓰거나 알맞은 용량의 새 버퍼를 만드세요.
- 버퍼가 재생 중일 때도 언제든 쓸 수 있어 내용을 실시간으로 교체할 수 있어요. 다만 현재 재생 중인 구간은 피하세요. 오디오 아티팩트가 들릴 수 있어요. 끊김 없이 오디오를 스트리밍하려면 FillBuffer의 streamingrefill 옵션을 쓰는 편이 나을 수 있어요.

## 같이 보기
Open, FillBuffer, GetStatus
