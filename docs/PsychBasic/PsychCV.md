# PsychCV — 컴퓨터 비전·AprilTag 마커 추적 MEX 모듈

> 📘 원문 번역본: [PsychCV — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychCV.md)

영상 처리와 컴퓨터 비전 기능을 제공하는 MEX 보조 모듈입니다. 메모리 버퍼 복사 및 `apriltag` 라이브러리 기반 2D/3D 마커 추적 하위 명령을 지원합니다.

## 자주 쓰는 예시

```matlab
versionInfo = PsychCV('Version');
inputBuffer = PsychCV('AprilInitialize', tagFamilyName, imageWidth, imageHeight, imageChannels);
detectedMarkers = PsychCV('AprilDetectMarkers');
PsychCV('AprilShutdown');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 실행할 하위 명령 (`'Version'`, `'Verbosity'`, `'CopyMatrixToMemBuffer'`, `'AprilInitialize'`, `'AprilDetectMarkers'`, `'AprilShutdown'`, `'AprilSettings'`, `'April3DSettings'`) | 사용 가능한 하위 명령 목록 출력 |
| `varargin` | 하위 명령별 인자 (`AprilInitialize`의 태그 패밀리·영상 크기·채널·형식·최대 태그 수, `AprilDetectMarkers`의 `markerSubset`·`infoType`, `AprilSettings`·`April3DSettings` 파라미터 등) | 하위 명령별 기본값 사용 (`AprilDetectMarkers`는 모두 `all`) |

## 주의할 점

- `AprilInitialize`로 감지기를 초기화해 사용한 뒤에는 관련 자원을 해제하기 위해 반드시 `PsychCV('AprilShutdown')`을 호출합니다.
- 공식 문서 안내 기준 지원 환경은 MATLAB 7.4(R2007a) 이상, Windows GNU Octave-3, Intel Mac(PowerPC 미지원)입니다.
- `'Aprilxxx'` 계열 하위 명령은 미시간 대학교·AprilRobotics의 `apriltag` 라이브러리(BSD-2 라이선스)를 사용하며, 세부 라이선스 조건은 Psychtoolbox 루트의 `License.txt`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychCV](https://psychtoolbox.org/docs/PsychCV) · 확인: 2026-12-26 · 관련: [PsychtoolboxVersion](PsychtoolboxVersion.md)</sub>
