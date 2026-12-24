# Screen('AddFrameToMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-AddFrameToMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('AddFrameToMovie')` 문서 전체 요약·재구성 (비동기 `Flip` 제약, `rect` 좌상단 기준 크기 고정 규칙, `bufferName`별 버퍼 및 영상 처리 파이프라인·스테레오·OpenGL-ES 주의사항, `moviePtr`, `frameduration`, 채널·비트 깊이 저장 특성). 단, 창 범위를 벗어난 `rect`의 오류 처리, `frameduration`의 비양수·비정수 입력 동작 등은 원문 미기재(`미확인`).

## 개요

`Screen('AddFrameToMovie')`는 **온스크린 창**, 오프스크린 창, 또는 **텍스처**에서 이미지를 읽어와 동영상의 새 비디오 프레임으로 추가합니다.

```matlab
Screen('AddFrameToMovie', windowPtr [,rect] [,bufferName] [,moviePtr=0] [,frameduration=1])
```

## 비동기 `Flip` 중 호출 제약

- `Screen('AsyncFlipBegin')`으로 비동기 `Flip`이 진행 중(pending)인 **온스크린 창**에 대해 `Screen('AddFrameToMovie')`를 호출하는 것은 **허용되지 않습니다**. 먼저 진행 중인 비동기 `Flip`을 완료해야 합니다.
- 비동기 `Flip`이 진행 중인 동안 **다른** 온스크린 창, 오프스크린 창, 또는 **텍스처**를 읽어오는 것은 가능하지만, 성능에 큰 악영향을 주므로 권장되지 않습니다.

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 이미지를 읽어올 **온스크린 창**, 오프스크린 창, 또는 **텍스처** 핸들 |
| `rect` | 창 전체 | 가져올 사각형 부분 영역(좌상단 좌표만 반영, 크기는 동영상 생성 시 고정) |
| `bufferName` | `'frontBuffer'` (온스크린 창 기준) | 이미지를 복사할 버퍼 이름(오프스크린 창·**텍스처**에서는 의미 없으며 조용히 무시) |
| `moviePtr` | `0` (`CreateMovie`로 생성한 첫 번째 동영상) | 프레임을 추가할 대상 동영상 핸들 |
| `frameduration` | `1` | 추가되는 프레임의 표시 지속 시간(동영상 프레임 간격 단위, `CreateMovie` 도움말 참고) |

## 주요 인자 세부 설명

### 1. `rect` (좌상단 기준 및 고정 프레임 크기)

- `rect`를 지정하면 **좌상단(top-left) 꼭짓점 좌표만 반영**되며, 우하단(bottom-right) 좌표와 `rect`로 지정한 너비·높이는 **무시**됩니다.
- 추가되는 비디오 프레임의 크기는 `Screen('CreateMovie')` 호출 시 정한 동영상의 고정 프레임 크기로 완전히 결정됩니다.
- 지정된 이미지 영역은 반드시 창 내부에 완전히 포함되어야 합니다.

### 2. `bufferName` (온스크린 창 대상)

오프스크린 창과 **텍스처**에서는 `bufferName`이 의미가 없어 조용히 무시됩니다. **온스크린 창**에서 지원하는 버퍼 이름은 다음과 같습니다.

| `bufferName` | 읽어오는 대상 및 특성 |
|---|---|
| `'frontBuffer'` (기본값) | 그 시점에 그래픽 카드 비디오 출력을 통해 디스플레이 장치로 전송 중인 이미지 |
| `'frontLeftBuffer'`, `'frontRightBuffer'` | 프레임 순차 스테레오(frame-sequential stereo) 모드에서 각각 왼쪽 눈·오른쪽 눈용으로 생성된 프런트 버퍼 이미지 |
| `'backBuffer'` | 더블 버퍼링 활성 시 다음 `Screen('Flip')` 호출 후 피험자가 보게 될 이미지 |
| `'backLeftBuffer'`, `'backRightBuffer'` | 프레임 순차 스테레오 + 더블 버퍼링 시 각각 왼쪽 눈·오른쪽 눈용 백 버퍼 이미지 |
| `'drawBuffer'` | Psychtoolbox 영상 처리 파이프라인(imaging pipeline) 활성 시 파이프라인 후처리가 적용되기 **전**의 미가공 백 버퍼 내용 |
| `'aux0Buffer'` ~ `'aux3Buffer'` | OpenGL AUX 버퍼 0~3의 내용. 주로 PTB 내부 디버깅 용도이며, 정확한 동작을 모른 채 조회하면 스크립트가 충돌(crash)함 |

- **영상 처리 파이프라인 후처리 반영**: `'frontBuffer'`, `'backBuffer'` 및 그 스테레오 변형들은 시스템 프레임버퍼에 실제로 인코딩되어 비디오 출력으로 나가는 최종 이미지를 반환합니다. 따라서 Retina 디스플레이 처리, 기하학적 변환, 색 변환, 일부 감마 보정, 스테레오 후처리, Bits#·Datapixx용 특수 픽셀 인코딩 등 파이프라인 후처리 결과가 반영되어, 온스크린 창에 직접 그린 크기·형식과 다를 수 있습니다.
- **OpenGL-ES 하드웨어 제한**: OpenGL-ES 그래픽 하드웨어에서는 `'backBuffer'`와 `'drawBuffer'`를 제외한 모든 `bufferName` 설정이 무시되며, 항상 `'drawBuffer'` 또는 `'backBuffer'`에서 이미지를 읽습니다(임베디드 하드웨어의 불가피한 시스템 제약).
- **최신 버퍼 보장 및 자체 스테레오 모드 주의사항**:
  - 원문 그대로: 영상 처리 파이프라인이 활성화된 경우 `'backBuffer'` 조회는 `Screen('Flip')`, `Screen('AsyncFlipBegin')`, 또는 `Screen('DrawingFinished')` 호출 이후에만 최신(`up to date`) 결과를 얻을 수 있으며, 그렇지 않으면 오래된(stale) 결과가 나올 수 있습니다. 또한 PTB 자체 구현(homegrown) 프레임 순차 스테레오 모드에서는 `Screen('Flip')` 또는 `Screen('DrawingFinished')` 이후 `'backLeftBuffer'`·`'backRightBuffer'` 조회는 명확히 정의되지만, `'frontLeftBuffer'`·`'frontRightBuffer'`·`'frontBuffer'` 조회는 좌·우 스테레오 이미지 할당이 사실상 우연에 맡겨져 좌·우 버퍼 이미지(`left- and rightBuffer images`)가 뒤바뀔 수 있습니다.
  - **[역주]** (1) 문서 상단에서는 `Screen('AsyncFlipBegin')`으로 비동기 `Flip`이 대기 중인 온스크린 창에 `AddFrameToMovie`를 호출할 수 없다고 명시하면서, 아래 `bufferName` 설명에서는 `'backBuffer'` 최신성 조건에 `Screen('AsyncFlipBegin')`을 함께 나열하고 있습니다(`GetImage` 문서의 버퍼 설명을 공유하며 생긴 서술 상충으로 보입니다). (2) 원문에 `"ie."`(`i.e.` 누락), `"up to date results"`(하이픈 누락: `up-to-date results`), `"left- and rightBuffer images"`(표기 혼용)가 있습니다. (3) 이 문서는 인자명을 소문자 `frameduration`으로 표기하는 반면 `Screen('CreateMovie')` 문서는 `frameDuration`으로 표기합니다.

### 3. `moviePtr` 및 `frameduration`

- `moviePtr`(기본값 `0`): `Screen('CreateMovie')`가 반환한 동영상 핸들입니다. 생략하면 `Screen('CreateMovie')`로 처음 생성한 동영상에 프레임이 추가됩니다.
- `frameduration`(기본값 `1`): 추가된 프레임의 표시 시간을 동영상 프레임 간격 단위로 지정합니다. 실제 표시 시간은 `frameduration / frameRate`초입니다(자세한 내용은 `Screen('CreateMovie?')` 참고).

## 이미지 저장 형식

- 동영상 프레임은 픽셀 색상 성분당 **`8`비트** 또는 **`16`비트** 해상도로, **`1`채널(RED)**, **`3`채널(RGB)**, 또는 **`4`채널(RGBA)**로 저장됩니다.
- 채널 수와 비트 깊이는 `Screen('CreateMovie')` 호출 시 결정되어 동영상 전체에서 고정됩니다.
- **OpenGL-ES** 하드웨어는 RGB 또는 RGBA의 `8`비트 저장만 지원합니다.
- 모든 비디오 코덱이 무손실 인코딩이나 모든 색상 채널의 인코딩을 지원하는 것은 아닙니다.

## 원문 미확인 사항

- `rect` 기준 영역이 창 경계를 벗어날 때의 정확한 처리(오류 발생 여부 등): `미확인`
- `frameduration`에 `0` 이하 또는 비정수 값을 전달했을 때의 동작: `미확인`
- 첫 번째 동영상을 `Screen('FinalizeMovie')`로 닫은 뒤 다른 동영상이 열려 있을 때 기본값 `moviePtr=0`의 동작: `미확인`

## 관련 함수

- `PutImage`, `CopyWindow`, `CreateMovie`, `FinalizeMovie`
