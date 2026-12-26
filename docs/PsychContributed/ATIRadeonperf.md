# ATIRadeonperf — PsychGPUControl용 GPU 설정 도우미 실행 파일

- 원문: https://psychtoolbox.org/docs/PsychContributed
- 확인 날짜: 2026-12-26
- 번역 범위: PsychContributed 목록 설명 (단독 페이지는 404로 확인)

`ATIRadeonperf_Linux`와 `ATIRadeonperf_Windows.exe`는 PsychGPUControl() 함수가 system() 호출로 부르는, 컴파일된 Linux·Windows 실행 파일이에요. 별도 프로세스로 시스템 셸에서 실행돼요.

이 바이너리들은 ATI/AMD 독점 저수준 API를 이용해 PsychGPUControl을 대신해 실제 GPU 설정 작업을 수행해요. API는 등록 개발자에게 로열티 없이 ADL SDK로 제공돼요. SDK 라이선스는 실행 파일 재배포는 허용하지만 소스 코드 형태 재배포는 허용하지 않아요. 그래서 이 도구들은 오픈소스나 자유 소프트웨어 라이선스가 아닌 사전 컴파일 바이너리로만 제공돼요. Mario Kleiner가 컴파일했으므로 추가 질문은 그에게 연락하라고 적혀 있어요.

호출 구문과 명령행 인자는 목록 설명에 없어 미확인이에요.
