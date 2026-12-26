# PsychCV

- **원문 URL**: https://psychtoolbox.org/docs/PsychCV
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `PsychCV` 문서 전체 요약·재구성 (모듈 개요, 저작권 및 서드파티 `apriltag` 라이선스 고지, 일반 정보·메모리 버퍼 복사·AprilTag 2D/3D 마커 추적 하위 명령 8종 호출 문법, 플랫폼 지원 안내). 단, 각 하위 명령의 세부 인자 자료형·기본값·반환 구조체와 Linux·최신 macOS(Apple Silicon) 지원 여부는 이 개요 페이지에 미기재(`미확인`).

## 개요

`PsychCV`는 영상 처리(image processing) 및 컴퓨터 비전(computer vision) 관련 다양한 기능을 제공하는 MEX 보조 모듈입니다. 인자 없이 명령 창에 `PsychCV`를 입력하면 사용 가능한 하위 명령 목록을 확인할 수 있습니다.

- **저작권 및 라이선스 고지**: `PsychCV` 자체는 Mario Kleiner(Copyright 2008 - 2024)의 MIT 라이선스 모듈입니다. AprilTag 마커 추적을 담당하는 `'Aprilxxx'` 계열 하위 명령은 미시간 대학교/AprilRobotics의 `apriltag` 라이브러리(`https://april.eecs.umich.edu/software/apriltag`, `https://github.com/AprilRobotics/apriltag`, BSD-2 clause 라이선스)를 사용하며, 세부 라이선스는 Psychtoolbox 루트의 `License.txt`를 참고하도록 안내합니다.
- **[역주]** 공식 페이지 상단 분류 경로는 `Psychtoolbox>PsychCV`로 표시되지만, 공식 `PsychBasic` 인덱스(`https://psychtoolbox.org/docs/PsychBasic`)에 등재된 모듈입니다.

## 하위 명령 목록

### 1. 일반 정보 및 설정

```matlab
version = PsychCV('Version');
oldlevel = PsychCV('Verbosity' [, level]);
```

- `Version`: `PsychCV` 모듈의 버전 정보를 반환합니다.
- `Verbosity`: 로그/출력 상세도(verbosity) 수준을 조회하거나 설정하고 이전 수준(`oldlevel`)을 반환합니다.

### 2. 메모리 버퍼 복사 보조

```matlab
PsychCV('CopyMatrixToMemBuffer', matrix, memBufferPtr);
```

- `CopyMatrixToMemBuffer`: 행렬(`matrix`) 데이터를 메모리 버퍼 포인터(`memBufferPtr`)로 복사합니다.

### 3. AprilTag 2D/3D 마커 추적 (`apriltag` 라이브러리)

```matlab
[inputImageMemBuffer] = PsychCV('AprilInitialize', tagFamilyName, imgWidth, imgHeight, imgChannels [, imgFormat][, maxNrTags]);
[detectedMarkers] = PsychCV('AprilDetectMarkers' [, markerSubset=all][, infoType=all]);
PsychCV('AprilShutdown');
[nrThreads, imageDecimation, quadSigma, refineEdges, decodeSharpening, criticalRadAngle, deglitch, maxLineFitMse, minWhiteBlackDiff, minClusterPixels, maxNMaxima] = PsychCV('AprilSettings' [, nrThreads][, imageDecimation][, quadSigma][, refineEdges][, decodeSharpening][, criticalRadAngle][, deglitch][, maxLineFitMse][, minWhiteBlackDiff][, minClusterPixels][, maxNMaxima]);
[glProjectionMatrix, camCalib, tagSize, minD, maxD] = PsychCV('April3DSettings' [, camCalib][, tagSize][, minD][, maxD]);
```

| 하위 명령 | 역할 요약 |
|---|---|
| `AprilInitialize` | 태그 패밀리(`tagFamilyName`), 영상 크기·채널·형식 및 최대 태그 수(`maxNrTags`)를 지정해 AprilTag 감지기를 초기화하고 입력 영상 메모리 버퍼(`inputImageMemBuffer`)를 반환 |
| `AprilDetectMarkers` | 입력 버퍼에서 마커를 검출하여 `detectedMarkers`로 반환 (`markerSubset`, `infoType` 기본 표기: `all`) |
| `AprilShutdown` | AprilTag 감지기를 종료하고 관련 자원을 해제 |
| `AprilSettings` | 스레드 수(`nrThreads`), 영상 축소율(`imageDecimation`), 블러·엣지 보정·임계값 등 감지기 세부 파라미터 11종을 조회 또는 설정 |
| `April3DSettings` | 카메라 캘리브레이션(`camCalib`), 태그 크기(`tagSize`), 최소·최대 깊이(`minD`, `maxD`) 등 3D 포즈 추정 및 OpenGL 투영 행렬(`glProjectionMatrix`) 설정을 조회 또는 변경 |

## 플랫폼 지원 안내

원문은 `PsychCV`가 비교적 최신 플랫폼에서만 지원된다고 명시합니다.

- **MATLAB**: `7.4 (R2007a)` 이상
- **Windows용 GNU Octave**: `Octave-3`
- **OS X (Macintosh)**: **Intel 기반 Macintosh**에서만 지원되며 **PowerPC** 기기에서는 지원되지 않음

- **[역주]** 위 플랫폼 안내는 구버전(`MATLAB 7.4 (R2007a)`, `Octave-3`, `OS/X`, Intel 대 PowerPC) 기준으로 작성된 문구입니다. Linux 환경 및 최신 macOS(Apple Silicon 포함)·최신 MATLAB/Octave 버전에서의 지원 여부는 이 페이지에 기재되어 있지 않습니다(`미확인`).

## 원문 미확인 사항

- Linux 및 최신 macOS(Apple Silicon 포함), 최신 MATLAB·GNU Octave 버전에서의 `PsychCV` 지원 및 사전 빌드 바이너리 제공 여부: `미확인`
- 8개 하위 명령 각각의 세부 인자 자료형·유효 범위·기본값(단, `AprilDetectMarkers`의 `markerSubset=all`, `infoType=all` 표기 제외) 및 반환 구조체 필드: `미확인`
- `AprilInitialize`에서 지원하는 `tagFamilyName` 전체 목록과 `imgFormat` 허용값: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (개별 하위 명령 문서: `PsychCV('Version')`, `PsychCV('Verbosity')`, `PsychCV('CopyMatrixToMemBuffer')`, `PsychCV('AprilInitialize')`, `PsychCV('AprilDetectMarkers')`, `PsychCV('AprilShutdown')`, `PsychCV('AprilSettings')`, `PsychCV('April3DSettings')`)
