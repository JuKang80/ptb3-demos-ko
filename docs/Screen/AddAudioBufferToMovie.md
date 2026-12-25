# Screen('AddAudioBufferToMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-AddAudioBufferToMovie
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('AddAudioBufferToMovie')` 문서 전체 요약·재구성 (함수 시그니처, `CreateMovie`의 `AddAudioTrack` 키워드 및 `gst-launch` 파이프라인 `name=ptbaudioappsrc` 사전 요구사항, `audioBuffer`의 `numChannels`×`numSamples` `double` 행렬 형식과 `-1.0`~`+1.0` 샘플 범위, 동영상 사운드 형식 변환 및 기존 오디오 트랙 이어 붙이기 동작). 단, 범위 초과 샘플값 처리 방식, 샘플레이트·코덱 지정 옵션, 비-`double` 또는 빈 행렬 입력 시 동작 및 비디오 프레임과의 동기화 세부 규칙은 원문 미기재(`미확인`).

## 개요

`Screen('AddAudioBufferToMovie')`는 오디오 데이터 샘플이 담긴 버퍼를 동영상 `moviePtr`에 추가하는 함수입니다.

```matlab
Screen('AddAudioBufferToMovie', moviePtr, audioBuffer);
```

- 전달된 오디오 버퍼는 동영상에 맞는 사운드 형식으로 변환된 뒤, 오디오 트랙에 이미 저장되어 있는 오디오 샘플 뒤에 이어 붙여(append)집니다.

## 사전 요구사항 (`CreateMovie` 설정)

대상 동영상은 반드시 `Screen('CreateMovie')` 호출 시 **오디오 트랙 쓰기를 활성화하는 옵션 문자열**로 생성되어 있어야 하며, 그렇지 않으면 이 함수는 실패합니다.

- **일반 옵션 문자열**: 옵션 문자열에 **`AddAudioTrack`** 키워드를 추가합니다.
- **`gst-launch` 스타일 파이프라인 설명**: 파이프라인 요소 중 하나에 **`name=ptbaudioappsrc`** 이름 옵션을 반드시 포함해야 합니다.

## 인자

| 인자 | 구분 | 설명 |
|---|---|---|
| `moviePtr` | 입력 (필수) | 오디오를 추가할 대상 동영상 핸들 (`Screen('CreateMovie')`로 생성) |
| `audioBuffer` | 입력 (필수) | `numChannels`행 × `numSamples`열 크기의 `double` 행렬. 각 행은 하나의 오디오 채널, 각 행의 열 원소는 개별 샘플을 인코딩 |

- **행렬 예시**: `2`×`48000` 행렬은 `2`채널 스테레오 사운드 트랙용 `48000`개 샘플을 나타냅니다.
- **샘플 값 범위**: 모든 샘플 값은 반드시 **`-1.0` ~ `+1.0`** 범위 안에 있어야 합니다.
- **[역주]** 원문에 다음 문법·서식 오류가 있습니다: (1) `"must be 'numChannels' rows by 'numSamples' columns double matrix"`에서 관사(`a ... double matrix`)가 누락되었으며, `"two channel"` / `"movie specific"`에서 복합 형용사 하이픈(`two-channel`, `movie-specific`)이 빠졌습니다. (2) 웹페이지 본문에서 일반 단어 `"Sample"`에 무관한 자동 링크(`<a href="Sample">Sample</a>`)가 걸려 있습니다. (3) 하단 `"###See also:"`에서 `#` 뒤 공백 누락으로 Markdown 제목이 렌더링되지 않고 원문 그대로 노출되며, 본문에서 핵심 선행 함수로 설명한 `CreateMovie`는 `See also` 목록에 포함되어 있지 않습니다.

## 원문 미확인 사항

- `audioBuffer` 샘플 값이 `-1.0` ~ `+1.0` 범위를 벗어났을 때의 동작(클리핑 vs 오류 발생): `미확인`
- 오디오 샘플레이트(Hz)·채널 수·오디오 코덱을 지정하는 `CreateMovie` 옵션 세부 구문 및 `audioBuffer` 채널 수 불일치 시 동작: `미확인`
- `audioBuffer`가 `double` 외 자료형(예: `single`, `int16`)이거나 빈 행렬일 때의 동작 및 비디오 프레임(`AddFrameToMovie`)과의 타임스탬프 동기화 규칙: `미확인`

## 관련 함수

- `FinalizeMovie`, `AddFrameToMovie`, `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex` (본문 언급: `CreateMovie`)
