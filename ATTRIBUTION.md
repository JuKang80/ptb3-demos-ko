# 출처 표기 · 라이선스 경계 · 검증 한계 (`ATTRIBUTION.md`)

## 1. 프로젝트 의도와 핵심 테제

**`ptb3-demos-ko`** 는 **인지실험 설계 용어 ↔ 재사용 가능한 Psychtoolbox-3(PTB-3) 코드 패턴**을 연결하는 교육·연구용 오픈 한국어 레퍼런스 허브입니다.

- **단순 번역 아카이브를 넘어선 구조**: 공식 데모(`PsychDemos/`)·문서(`PsychDocumentation/`)의 실행 코드를 100% 보존하면서 한국어 주석을 제공하고, 공식 웹 문서 핵심 요약(`docs/`)과 실험 목적·개념·함정·함수를 잇는 지식 그래프([`ontology/`](ontology/README.md))를 함께 유지합니다.
- **투명한 출처 및 라이선스 준수**: 외부 저장소·튜토리얼·포럼에서 참고한 설계 아이디어와 커리큘럼 구조는 출처와 라이선스, 그리고 **명시적인 비복제(non-copy) 경계**를 아래 표에 모두 공개합니다.

---

## 2. 출처 · 라이선스 · 비복제 경계 총괄표

| 출처 | URL | 라이선스 | 참고한 아이디어·내용 | 명시적 비복제(Non-Copy) 경계 |
|---|---|---|---|---|
| **Psychtoolbox 공식 웹 문서 — 요약 가이드 (`docs/`)** | https://psychtoolbox.org/docs/ | Psychtoolbox-3 배포 라이선스 (대부분 MIT, 개별 항목 표기 따름; [`License.txt`](License.txt)) | `docs/` 하위 16개 섹션(1,578개 문서)의 함수 시그니처, 매개변수, OS별 주의사항, 관련 함수 관계 요약 | **원문 전문 복제 금지.** 핵심 동작·인자·주의사항 중심으로 한국어로 재구성·요약하며, 모든 문서 상단 또는 하단에 원문 URL·확인 날짜·번역 범위를 명시합니다. |
| **Psychtoolbox 공식 웹 문서 — 원문 충실 번역 (`docs-full-ko/`)** | https://psychtoolbox.org/docs/ | Psychtoolbox-3 배포 라이선스 (MIT/GPL 원저작자 귀속, 개별 항목 표기 따름; [`License.txt`](License.txt)) | `docs-full-ko/` 트랙(Issue #53): 공식 웹 문서 원문의 문단·옵션·매개변수·반환값·주의사항·관련 항목을 생략 없이 한국어로 충실 번역 | **원저작자·라이선스 귀속 및 트랙 분리 필수.** 각 문서 상단에 공식 원문 URL(`https://`), 확인 날짜, 번역 범위(전문), 저작권·출처(원저작자 귀속), 실기 미검증 여부, `docs/` 요약본 상호 링크를 명시합니다. 별도 비상업·재배포 제한이 붙은 문서는 제외합니다. |
| **Psychtoolbox-3 공식 저장소 (`Psychtoolbox-3/Psychtoolbox-3`)** | https://github.com/Psychtoolbox-3/Psychtoolbox-3 | MIT 주축 + 일부 컴포넌트 LGPL/BSD/GPL 등 혼합 ([`License.txt`](License.txt) 준수) | `PsychDemos/`(160개)·`PsychDocumentation/`(24개) 원본 `.m` 파일의 영어 주석을 한국어로 번역하고 공식 폴더 구조를 동일하게 유지 | 실행 코드는 100% 무변경(`scripts/verify_translation.py` 검증). 원본 저자·이력·`License.txt` 보존. **비상업 전용 또는 별도 제약이 있는 `PsychContributed/` `.m` 소스 코드는 저장소에 일체 포함하지 않음**(`docs/PsychContributed/`에는 공개 웹 문서 설명 요약만 수록). |
| **`cpp-lln-lab/CPP_PTB`** | https://github.com/cpp-lln-lab/CPP_PTB | MIT | `cfg` 2단계 초기화 구조, 시야각(visual angle) 변환 흐름, `KbQueue`/BIDS 로깅 규약, 외부 트리거·EyeLink 연동 패턴 아이디어 참고 | **코드 직접 복제 없음.** 인지실험 설계 패턴과 온톨로지·가이드북 구조 설계 아이디어를 참고하며, 본 저장소는 순수 PTB-3 API 중심 레퍼런스를 유지합니다. |
| **`soupandpsy/amazing-psycoder-skills`** | https://github.com/soupandpsy/amazing-psycoder-skills | MIT (`v1.4.0`) | RT 시작점 계약(onset 기준점), 결측·특수시행 처리, 증분 저장·크래시 복구 테스트, PTB-3 안티패턴 체크리스트 아이디어 참고 | **원본 스킬 파일·코드·문구 직복제 없음.** PsychoPy/jsPsych 전용 내용과 중복 분석 래퍼는 제외하고, 실험 설계·검수 관점의 점검 항목 아이디어만 참고합니다. |
| **Peter Scarfe PTB-3 Tutorials** | http://peterscarfe.com/ptbtutorials.html | 개별 웹사이트 저작권 (원저작자 귀속) | 초보자 대상 단계별 입문 설명 흐름(화면 초기화 → 도형·텍스트 → 타이밍·입력 → 애니메이션) 참고 | **튜토리얼 원문·예제 코드 일체 미복제.** 입문자 학습 순서와 개념 설명 흐름 구성만 참고합니다. |
| **`alyav/PsychtoolboxWorkshop`** | https://github.com/alyav/PsychtoolboxWorkshop | MIT | 워크숍 기반 단계별 커리큘럼 구성과 실습 주제 배열 참고 | **강의 슬라이드·예제 코드 미복제.** 커리큘럼 구조와 학습 단계 설계만 참고합니다. |
| **Psychtoolbox Discourse** | https://psychtoolbox.discourse.group | 커뮤니티 게시글 (개별 작성자 저작권) | 실전 트러블슈팅 사례(VBL 동기화 실패, 외부 장치·`Priority` 충돌, OS별 디스플레이·입력 함정 등) 유형 파악 참고 | **게시글 원문·답변 복제 없음.** 반복 보고되는 문제 유형과 진단 원칙만 정리하여 함정(`pitfall`)·`[역주]` 안내에 반영합니다. |
| **`ShenCiao/PsychtoolboxDemosChinese`** | https://github.com/ShenCiao/PsychtoolboxDemosChinese | **GPL-3.0** | 입문자를 위한 목차 구성 및 단계별 학습 기획 의도만 참고 | **GPL-3.0 경계 엄수: 코드·주석·번역문 일체 미복제.** 어떤 소스 파일이나 문장도 가져오지 않으며, 오직 목차와 입문 단계 기획 의도만 참고했습니다. |

---

## 3. 정직한 검증 한계 (Verification Limitations)

본 저장소는 정적 무결성 검증을 자동화하고 있으나, 실제 연구·실험 적용 전 반드시 인지해야 할 한계가 존재합니다.

1. **MATLAB / PTB-3 실기 실행(Runtime) 미검증 범위**
   - [`scripts/verify_translation.py`](scripts/verify_translation.py)는 번역된 `PsychDemos/` 및 `PsychDocumentation/` 184개 `.m` 파일에서 주석·빈 줄을 제외한 실행 코드가 공식 원본과 100% 일치함(0 diff)을 정적으로 보장합니다.
   - 그러나 **실제 MATLAB/Octave + PTB-3 런타임 환경(macOS, Windows, Linux 각 버전, GPU 드라이버, 모니터 주사율, 아이트래커·EEG/fMRI 트리거·시리얼/USB·오디오 인터페이스 등 외부 장비 연동)** 에서의 실기 실행 및 밀리초 단위 타이밍 계측은 본 저장소 차원에서 전수 검증하지 않았습니다.
   - 특히 [`Priority`](docs/PsychBasic/Priority.md)·[`MaxPriority`](docs/PsychBasic/MaxPriority.md), [`Screen('Flip')`](docs/Screen/Flip.md), [`PsychPortAudio`](docs/PsychSound/PsychPortAudio-Open.md) 등 타이밍·하드웨어 민감 API는 본 실험 전 반드시 실험실 실기 환경에서 [`VBLSyncTest`](docs/PsychTests/VBLSyncTest.md) 및 외부 장비 응답 테스트로 교차 검증해야 합니다.
2. **공식 단독 웹 페이지 HTTP 404 요약 문서 존재**
   - `psychtoolbox.org/docs/` 수집 과정에서 일부 항목(현재 42개 문서에서 명시적 HTTP 404 확인; 예: 일부 `PsychContributed`, `PsychDemos`, `PsychHardware`, `PsychSound`, `PsychTests`, `PsychProbability` 하위 항목)은 공식 웹사이트의 단독 함수 페이지가 **HTTP 404**를 반환하거나 목차 한 줄 설명만 존재했습니다.
   - 해당 문서들은 추측으로 내용을 채우지 않고, 상위 섹션 목차 설명을 기반으로 요약하면서 문서 상단과 본문에 `HTTP 404` 확인 사실·확인 날짜·`미확인` 항목을 투명하게 명시했습니다.
3. **공식 버전 변화 및 원문 미기재 사항**
   - `docs/` 요약 문서는 각 문서에 기재된 확인 날짜 기준의 공식 웹 문서를 반영하므로, 최신 PTB-3 릴리스나 최신 OS(Apple Silicon macOS, Windows 11, 최신 Linux 커널/Wayland 등)의 동작 변화는 로컬 설치본의 `help <함수명>` 및 공식 소스 코드와 함께 확인하는 것이 안전합니다.

---

## 4. 관련 문서

- 프로젝트 개요 및 전체 목록: [`README.md`](README.md)
- Psychtoolbox-3 원본 라이선스 전문: [`License.txt`](License.txt)
- PTB-3 한국어 온톨로지 스키마 및 빌드 안내: [`ontology/README.md`](ontology/README.md)
