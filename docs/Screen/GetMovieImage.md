# Screen('GetMovieImage')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetMovieImage
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('GetMovieImage')` 문서 전체 요약·재구성 (비디오 프레임 **텍스처** 획득, `waitForImage` 대기/폴링 동작, `fortimeindex` 시점 지정 조건, `timeindex` 제시 타임스탬프, `specialFlags`, `specialFlags2`). 단, `timeindex` 단위 명시 여부와 플래그 비트 조합 세부 사항 등은 원문 미기재(`미확인`).

## 개요

`Screen('GetMovieImage')`는 온스크린 창 `windowPtr`에 표시할 새 **텍스처** 이미지를 동영상 객체 `moviePtr`에서 가져와 텍스처 핸들 `texturePtr`을 반환합니다.

```matlab
[ texturePtr [timeindex]]=Screen('GetMovieImage', windowPtr, moviePtr, [waitForImage=1], [fortimeindex], [specialFlags = 0] [, specialFlags2 = 0]);
```

- 원문 그대로: 성공 완료를 `"on successfull completion"`으로, 동영상 종료 조건을 `"because movie has reached its end"`로, 재생 엔진을 `[GStreamer](GStreamer)`로 표기합니다.
- **[역주]** (1) 원문에 `"successfull"`(`successful`의 철자 오타)가 있습니다. (2) `"because movie"`에 정관사(`the movie`)가 빠져 있습니다. (3) 공식 웹사이트 HTML에 `[GStreamer](GStreamer)` 마크다운 링크 구문이 그대로 노출되어 있으며, 시그니처 대괄호 안쪽과 앞뒤 공백·쉼표 배치가 불균일합니다.

## 반환값

| 반환값 | 설명 |
|---|---|
| `texturePtr` | 성공 시 새 비디오 프레임의 **텍스처** 핸들. `waitForImage=0`일 때 준비된 프레임이 없으면 `0`, 반복 모드가 아닌 상태에서 동영상 끝에 도달해 더 이상 프레임이 준비되지 않으면 `-1` 반환(`specialFlags2=2`일 때는 실제 텍스처를 만들지 않고 `1` 반환) |
| `timeindex` (선택) | 동영상 시작 시점 대비 해당 이미지가 표시되어야 하는 정확한 제시 타임스탬프(presentation timestamp). `specialFlags2=1`이면 항상 `0` 반환 |

- 원문 그대로: `timeindex` 설명에 `"wrt. to the start of the movie"`라고 적혀 있습니다.
- **[역주]** `"wrt."` 자체가 `"with respect to"`의 약어이므로 뒤의 `"to"`가 중복되어 있습니다.

## 주요 선택 인자

### 1. `waitForImage` (기본값 `1`)

- **`1` (기본값)**: 새 이미지가 준비될 때까지 함수가 대기합니다.
- **`0`**: 대기하지 않고 새 이미지 준비 여부만 폴링(poll)합니다. 준비된 이미지가 없으면 `texturePtr=0`을, 반복 재생 모드가 아닌 동영상이 끝에 도달했으면 `-1`을 반환합니다.

### 2. `fortimeindex` (선택)

- 다음 순서의 프레임 대신 지정한 시각 `fortimeindex`(초 단위)에 가장 가까운 프레임을 요청합니다.
- **적용 조건**:
  1. 재생이 정지된 상태이거나,
  2. GStreamer 재생 엔진에서 적합한 동영상 포맷을 `async` 플래그 및 충분한 버퍼링과 함께 열어 정방향 재생 중 비동기적으로 프레임을 가져오는 경우.
- 그 외 모든 상황에서는 `fortimeindex`가 **조용히 무시**되므로, `fortimeindex`를 사용할 때는 반환된 `timeindex`가 요청한 시점 조건을 실제로 충족하는지 항상 확인해야 합니다.

### 3. `specialFlags` (기본값 `0`)

반환되는 **텍스처**의 특수 생성 요구사항을 지정합니다.

| 값 | 동작 및 유의사항 |
|---|---|
| `1` | `GL_TEXTURE_2D` 텍스처로 생성 시도. 단, 아래 `specialFlags=2` 또는 `Screen('OpenMovie')`의 `pixelFormat > 4`와 함께 쓰는 것은 잘 지원되지 않음 |
| `2` | 가능한 최고 공간 정밀도로 그릴 수 있도록 텍스처 준비(세부 설명은 `Screen('MakeTexture')`의 `specialFlags == 2` 참고) |
| `8` | `GL_TEXTURE_2D` 텍스처의 자동 밉맵(mipmap) 생성 방지 |
| `32` | 인자 없는 `Screen('Close')` 호출 시 텍스처가 자동 닫히지 않도록 방지 |

- 원문 그대로: `32` 설명에서만 소문자 `'specialflags'`로 표기되어 있습니다.
- **[역주]** 다른 곳의 `'specialFlags'`와 대소문자가 다릅니다.

### 4. `specialFlags2` (기본값 `0`)

추가 동작 제어 플래그입니다.

| 값 | 동작 및 유의사항 |
|---|---|
| `1` | `timeindex`에 제시 타임스탬프를 반환하지 않고 항상 `0`을 반환하며, 내장 누락 프레임 감지기도 비활성화. 저사양 시스템에서 고부하 영상 재생 시 약간의 연산 시간을 아낄 수 있으나 환경에 따라 효과가 다름 |
| `2` | 실제 비디오 **텍스처**를 생성·반환하지 않고 핸들 값 `1`만 반환. 단일 프레임 단위 고속 정방향 탐색(seeking)이나 벤치마킹에 유용 |

## 원문 미확인 사항

- `timeindex`의 시간 단위 명시 여부(`fortimeindex`만 초 단위로 명시되며 `timeindex` 자체의 단위는 본 원문 미명시): `미확인`
- `waitForImage=1`일 때 동영상이 끝에 도달한 경우의 반환값(원문은 `waitForImage=0` 문맥에서만 `0`·`-1`을 명시): `미확인`
- `specialFlags` 및 `specialFlags2` 내 여러 플래그 값을 합산 조합할 수 있는지 여부와 미기재 비트 값(`4`, `16` 등): `미확인`

## 관련 함수

- `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `GetMovieImage`가 함께 기재되어 있습니다.
