# PsychPortAudio('GetAudioData') — 캡처한 오디오 데이터 가져오기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-GetAudioData
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[audiodata absrecposition overflow cstarttime] = PsychPortAudio('GetAudioData', pahandle [, amountToAllocateSecs][, minimumAmountToReturnSecs][, maximumAmountToReturnSecs][, singleType=0]);
```

오디오 장치에서 캡처한 오디오 데이터를 가져와요. `pahandle`은 데이터를 가져올 장치의 핸들이에요.

`audiodata`는 부동소수점 형식 오디오 데이터 행렬로, 각 행이 사운드 채널 하나, 각 열이 채널별 샘플 하나예요. 반환 샘플은 -1.0에서 +1.0 범위이고 0.0은 무음이에요. 재생 쪽과 마찬가지로, 변환·범위 검사 비용을 아끼도록 최적 형식·샘플레이트 그대로 받게 한 제한적 인터페이스예요.

캡처를 시작하기 전에 이 함수를 한 번 불러, 주기적 호출 사이에 캡처 데이터를 담을 내부 버퍼를 할당해야 해요. 요청 버퍼 크기를 초 단위 `amountToAllocateSecs`로 줘요. 캡처 시작 뒤에는 내부 버퍼를 `audiodata` 행렬로 비우기 위해 최소 `amountToAllocateSecs`초마다 주기적으로 불러야 하며, 충분히 자주 부르지 않으면 사운드 데이터를 잃어요.

- `minimumAmountToReturnSecs`: 호출마다 반환할 녹음 데이터의 선택적 최소량이에요. 드라이버는 그만큼 모을 때까지, 또는 캡처 엔진이 멈출 때까지 스크립트로 제어를 돌려주지 않아요. 설정하지 않으면 있는 만큼(없으면 빈 행렬) 즉시 반환해요.
- `maximumAmountToReturnSecs`: 반환할 사운드 데이터 양을 특정 초 단위 길이로 제한하는 선택 인자예요. 기본값은 있는 만큼 다 받아요.
- 둘을 같은 값으로 주면(단, `amountToAllocateSecs` 버퍼 크기보다 훨씬 작게) 항상 고정 크기 `audiodata` 행렬을 받아요. 후처리에 편하고 메모리 단편화를 줄이거나 피할 수 있어요.
- `singleType`을 1로 두면 `double()` 대신 `single()` 행렬을 반환해요. 기본값은 `double()`예요. `single()`은 메모리를 절반만 쓰면서 최대 24비트 ADC 하드웨어까지 오디오 정밀도 손실이 없어요.

## 선택 반환값
- `absrecposition`: 반환 행렬 첫 열의 절대 위치(샘플 단위)예요. 샘플 0이 이 세션에서 처음 녹음된 샘플이라고 가정해요. `PsychPortAudio('Start')`로 새 캡처 세션을 시작할 때마다 카운트가 초기화돼요. 호출마다 새 청크를 받으므로, 이 값으로 모든 호출 결과를 하나의 끊김 없는 녹음으로 이어 붙일 수 있어요.
- `overflow`: 0이면 정상이에요. 1이면 충분히 자주 부르지 못해 내부 녹음 버퍼 용량을 넘겼고 캡처 데이터를 잃어 녹음에 빈틈이 생긴 거예요. 내부 버퍼는 호출 사이에 녹음 데이터를 넉넉히 담을 만큼 크게 할당하세요. 예를 들어 시행 루프에서 1초에 한 번 부를 예정이면 최소 2초 버퍼를 할당해 여유를 두는 식이에요. 각 녹음 시간의 상한을 안다면 충분한 크기로 할당하고 녹음 끝에 한 번에 가져올 수도 있어요.
- `cstarttime`: 이 녹음의 첫 샘플이 하드웨어 사운드 입력에 캡처된 시스템 시간(초) 추정치예요. 설정을 미리 꼼꼼히 보정한 뒤에야 밀리초 수준까지 믿을 수 있어요.

[역주] 원문에 "from a audio device", "inbetween", "call this function frequent enough" 같은 문법·철자 오류가 있어요. 의미는 각각 "오디오 장치에서", "사이에", "충분히 자주"로 읽혀요.

## 같이 보기
Open, GetDeviceSettings
