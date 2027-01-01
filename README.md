# ptb3-demos-ko

**Psychtoolbox-3(PTB-3)** 공식 데모(`PsychDemos`)와 안내 문서(`PsychDocumentation`)의 실행 코드는 그대로 두고 영어 주석만 한국어로 번역하며, 공식 함수 문서의 한국어 가이드와 온톨로지를 함께 제공하는 저장소입니다.

## 바로 보기

- **웹에서 저장소 탐색**: https://github.com/JuKang80/ptb3-demos-ko
- **함께 보는 인터랙티브 웹 가이드북 (`ptb3-guide-preview`)**: https://jukang80.github.io/ptb3-guide-preview/
- **로컬에서 바로 실행·열람**:
  ```bash
  git clone https://github.com/JuKang80/ptb3-demos-ko.git
  ```
  Psychtoolbox-3가 설치된 MATLAB 또는 Octave에서 `PsychDemos/` 아래 데모 스크립트를 실행하거나 `docs/`·`docs-full-ko/` 마크다운 문서를 바로 열람합니다.

## 폴더 구조

| 경로 | 역할 |
|---|---|
| [`PsychDemos/`](PsychDemos/) | 실행 코드 무변경, 영어 주석만 한국어로 번역한 공식 PTB-3 데모 스크립트 |
| [`PsychDocumentation/`](PsychDocumentation/) | 수직 동기화, 다중 디스플레이, 드라이버 등 공식 기술 안내 문서 한국어 번역 |
| [`docs/`](docs/) | 공식 함수 문서 핵심 동작·인자·주의사항 중심 10초 가독성 한국어 요약 가이드 |
| [`docs-full-ko/`](docs-full-ko/) | 공식 웹 문서 원문을 생략 없이 옮긴 한국어 전문 번역 (`docs/`와 상호 링크) |
| [`ontology/`](ontology/README.md) | 실험 목적·핵심 개념·대표 함정·함수를 연결한 PTB-3 지식 그래프 JSON |
| [`scripts/`](scripts/) | 번역 코드 무변경 검증, 문서 링크·형식 검증, 온톨로지 빌드 스크립트 |

## 핵심 특징

- **실행 코드 100% 무변경**: `%` 주석과 빈 줄을 제외하면 공식 Psychtoolbox-3 원본 `.m` 파일과 코드가 완전히 일치합니다.
- **공식 디렉터리 구조 유지**: 공식 배포판과 동일한 상대 경로(`PsychDemos/`, `PsychDocumentation/`)를 그대로 따릅니다.
- **요약 + 전문 이중 문서 트랙**: 빠른 확인용 [`docs/`](docs/)와 원문 전체 확인용 [`docs-full-ko/`](docs-full-ko/)를 상호 링크로 분리 운영합니다.
- **PTB-3 지식 그래프 제공**: 실험 목적에서 개념·함수·함정으로 이어지는 탐색용 온톨로지 데이터([`ontology/README.md`](ontology/README.md))를 제공합니다.
- **투명한 출처·비복제 경계**: 외부 참고 저장소와 튜토리얼의 라이선스 및 비복제 경계를 [`ATTRIBUTION.md`](ATTRIBUTION.md)에 공개합니다.

## 한계 및 주의사항

- **학술·학습용 무보증(AS-IS)**: 비영리 연구·교육 목적 프로젝트로, 번역 오역이나 실험 환경·타이밍 이슈에 대해 보증하지 않습니다. 실제 실험 적용 전 반드시 공식 코드와 로컬 `help <함수명>`으로 교차 확인하세요.
- **공식 웹 문서 HTTP 404 항목**: 공식 사이트에 단독 페이지가 없는 일부 항목은 상위 목차 설명을 바탕으로 요약하며, 세부 현황은 [`ATTRIBUTION.md`](ATTRIBUTION.md)에 정리했습니다.
- **환경·버전 변화**: 최신 PTB-3 릴리스와 OS·GPU 드라이버(macOS Apple Silicon, Windows, Linux Wayland 등)에 따른 동작 차이는 실제 실험 장비에서 직접 검증해야 합니다.
- **라이선스 제외 범위**: `PsychContributed/` 등 비상업 전용·재배포 제한이 있는 `.m` 소스 코드는 포함하지 않습니다.

## 출처 및 라이선스

- **Psychtoolbox-3 공식 저장소**: https://github.com/Psychtoolbox-3/Psychtoolbox-3 (확인: 2026-12-21)
- **Psychtoolbox 공식 웹 문서**: https://psychtoolbox.org/docs/ (확인: 2027-01-01)
- **외부 참고 출처·비복제 경계**: [`ATTRIBUTION.md`](ATTRIBUTION.md)
- **라이선스**: 원본 Psychtoolbox-3의 [`License.txt`](License.txt) 및 각 파일 상단의 저작권·변경 이력을 그대로 유지합니다(MIT 주축, 개별 컴포넌트 라이선스 준수).

## 논문 인용 안내

이 저장소의 데모를 학습·연구에 활용한 뒤 논문을 작성할 때는 Psychtoolbox 공식 안내에 따라 원본 개발팀의 논문을 함께 인용해 주세요.

- Brainard, D. H. (1997). The Psychophysics Toolbox. *Spatial Vision*, 10, 433–436.
- Pelli, D. G. (1997). The VideoToolbox software for visual psychophysics: Transforming numbers into movies. *Spatial Vision*, 10, 437–442.
- Kleiner, M., Brainard, D., & Pelli, D. (2007). What's new in Psychtoolbox-3? *Perception*, 36 (ECVP Abstract Supplement).
