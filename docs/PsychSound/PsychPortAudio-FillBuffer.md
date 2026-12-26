# PsychPortAudio('FillBuffer') — 재생 버퍼에 오디오 데이터 채우기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-FillBuffer
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[underflow, nextSampleStartIndex, nextSampleETASecs] = PsychPortAudio('FillBuffer', pahandle, bufferdata [, streamingrefill=0][, startIndex=Append]);
```

PortAudio 오디오 장치의 재생 버퍼를 채워요. `pahandle`은 채울 장치의 핸들이에요.

## bufferdata 형식
- 보통 double() 또는 single() 형식의 행렬이에요. 각 행이 사운드 채널 하나, 각 열이 채널별 샘플 하나예요.
- 부동소수점 값만 지원하고, 샘플은 -1.0에서 +1.0 사이여야 하며 0.0이 무음이에요.
- 의도적으로 제한적인 인터페이스예요. 최적 형식과 샘플레이트 그대로 데이터를 줘야 드라이버가 샘플레이트 변환·형식 변환·범위 검사/클리핑에 시간과 지연을 쓰지 않아요.
- 행렬 대신 PsychPortAudio('CreateBuffer', ...)로 미리 만든 오디오 버퍼의 핸들을 넘길 수도 있어요. 내용이 표준 버퍼로 복사되므로 원본 버퍼는 지워도 안전해요.

## streamingrefill
- 기본값 0이면 스트리밍 리필을 하지 않아요. 재생이 멈춘 상태에서 버퍼를 한 번에 채우고, SetLoop으로 설정한 재생 루프는 채운 버퍼 전체 크기로 초기화돼요.
- 1이면 재생 중에도 즉시 버퍼를 다시 채워요. 스트리밍 재생이나 실시간 오디오 피드백 루프에 유용해요. 다만 실제로는 이미 재생된 데이터를 새 데이터로 교체하는 방식이라, 재생된 양보다 많이 채우려 하면 공간이 생길 때까지 기다려요. 전체 버퍼 용량보다 많이 채우려 하면 실패해요.
- 2이면 공간이 충분해지길 기다리지 않고 항상 즉시 채워요. 들리는 아티팩트나 데이터 덮어쓰기가 생길 수 있어, 정말 뭘 하는지 알 때만 쓰라고 원문은 경고해요.
- streamingrefill이 0이 아닐 때 `startIndex`를 주면 그 선형 샘플 인덱스 위치부터 채우고, 생략하면 현재 버퍼 내용 끝에 이어 붙여요. 스트리밍 리필이 아니면 startIndex는 무시돼요.

## 반환값
- `underflow`: 1이면 제때 다시 채우지 못해 버퍼가 언더플로했고, 재생에 들리는 글리치가 있었으며 이후 재생 타이밍이 어긋난 상태예요.
- `nextSampleStartIndex`: 이번 호출에서 추가한 마지막 샘플 다음에 올 샘플의, 재생 시작 이후 누적 샘플 인덱스예요. 다음 FillBuffer 호출의 첫 샘플 위치예요.
- `nextSampleETASecs`: 재생 중이 아니면 NaN이에요. 스트리밍 리필 중에는 nextSampleStartIndex 샘플의 예측 오디오 시작 시점(초)이 들어와요. 버퍼가 커서 먼 미래의 샘플까지 담고 있으면 예측 오차가 쌓일 수 있어요.
