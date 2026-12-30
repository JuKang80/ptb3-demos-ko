# PsychCV — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychCV
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychCV — 컴퓨터 비전·AprilTag 마커 추적 MEX 모듈](../../docs/PsychBasic/PsychCV.md)

---

##### Psychtoolbox > PsychCV

`PsychCV` — 영상 처리 및/또는 컴퓨터 비전과 관련된 다양한 기능을 제공하는 보조 모듈입니다.

Copyright 2008 - 2024 Mario Kleiner. MIT 라이선스로 배포됩니다. 정적으로 포함될 수 있는 라이브러리의 라이선스는 아래를 참고합니다. 이 모듈은 여러 서드파티 소프트웨어를 사용하므로, 해당 구성 요소에 대한 출처 표기는 다음과 같습니다.

April tag 추적을 위한 `'Aprilxxx'` 하위 함수들은 다음 위치의 `apriltag` 라이브러리를 사용하여 구현되었습니다.

- https://april.eecs.umich.edu/software/apriltag
- https://github.com/AprilRobotics/apriltag

`apriltag` 라이브러리는 BSD-2 조항 라이선스(BSD-2 clause license)로 배포됩니다. 자세한 내용은 Psychtoolbox 메인 `License.txt` 파일을 참고합니다.

### 일반 정보 및 설정 (General information and settings)

```matlab
version = PsychCV('Version');
oldlevel = PsychCV('Verbosity' [,level]);
```

### 메모리 버퍼 복사를 위한 보조 함수 (Helper functions for memory buffer copies)

```matlab
PsychCV('CopyMatrixToMemBuffer', matrix, memBufferPtr);
```

### `apriltag` 2D/3D April tag 마커 추적 라이브러리 지원 (Support for the apriltag 2D/3D april tag marker tracking library)

```matlab
[inputImageMemBuffer] = PsychCV('AprilInitialize', tagFamilyName, imgWidth, imgHeight, imgChannels [, imgFormat][, maxNrTags]);
[detectedMarkers] = PsychCV('AprilDetectMarkers'[, markerSubset=all][, infoType=all]);
PsychCV('AprilShutdown');
[nrThreads, imageDecimation, quadSigma, refineEdges, decodeSharpening, criticalRadAngle, deglitch, maxLineFitMse, minWhiteBlackDiff, minClusterPixels, maxNMaxima] = PsychCV('AprilSettings' [, nrThreads][, imageDecimation][, quadSigma][, refineEdges][, decodeSharpening][, criticalRadAngle][, deglitch][, maxLineFitMse][, minWhiteBlackDiff][, minClusterPixels][, maxNMaxima]);
[glProjectionMatrix, camCalib, tagSize, minD, maxD] = PsychCV('April3DSettings' [, camCalib][, tagSize][, minD][, maxD]);
```

`PsychCV`는 컴퓨터 비전 응용 프로그램을 위한 MEX 파일입니다. `PsychCV`에는 많은 함수가 포함되어 있으며, 목록을 보려면 `"PsychCV"`를 입력합니다.

```matlab
PsychCV
```

`PsychCV`는 최신 플랫폼에서만 지원된다는 점에 유의합니다. 예를 들어 Windows에서는 MATLAB 버전 7.4(R2007a) 이상 또는 Octave-3에서 지원되며, OS/X에서는 Intel 기반 Macintosh 컴퓨터에서만 지원되고 PowerPC 머신에서는 지원되지 않습니다.
