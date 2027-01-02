# PsychSound — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychSound
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychSound — 사운드 폴더 개요 (PsychPortAudio·OpenAL)](../../docs/PsychSound/PsychSound.md)

---

##### > Psychtoolbox > PsychSound

`Psychtoolbox:PsychSound` — OpenAL과 [PsychPortAudio](PsychPortAudio.md)에 기반한 Psychtoolbox 사운드 함수들입니다.

대부분의 사용자처럼 "전통적인" 오디오 캡처나 출력 지원이 필요하다면, 우수한 [PsychPortAudio](PsychPortAudio.md) 드라이버에 대한 정보를 `"help PsychPortAudio"`와 `"help InitializePsychSound"`에서 확인하십시오.

3D 공간화(spatialized) 사운드 출력이 필요하다면 계속 읽어 보십시오!

Psychtoolbox를 사용하면 네이티브 C 또는 C++ 코드에서 호출하는 것과 거의 동일한 방식으로 MATLAB 환경에서 저수준 OpenAL 명령을 직접 호출할 수 있습니다. 이를 통해 MATLAB에서 OpenAL 함수를 호출하여 최신 사운드 하드웨어의 성능을 활용한 사운드 녹음 알고리즘과 3D 사운드 출력 알고리즘을 작성하고 사용할 수 있습니다.

MATLAB에서 OpenAL에 접근하는 기능은 OpenGL용 MOGL 툴박스에서 파생된 "Matlab OpenAL toolbox"([MOAL](MOAL.md))가 제공합니다.

OpenAL은 무료(자유 소프트웨어)이며 크로스플랫폼(Windows, Macintosh, Linux)을 지원하는 고효율·학습이 쉽고 유연한 오디오 라이브러리로, 3D 공간화 사운드, 다채널 지원, 스트리밍(streaming), 오디오 캡처(capture), 에코(echo)·리버브(reverb)·감쇠(attenuation)·도플러 효과(doppler effects) 등의 특수 효과와 같은 고급 기능을 포함하고 있습니다. 프로그래밍 모델과 API가 OpenGL과 매우 유사하므로, OpenGL 프로그래머는 이 라이브러리에 즉시 익숙해질 수 있으며 3D 그래픽스 코드를 그에 대응하는 3D 사운드로 확장하기도 매우 쉽습니다.

MOAL은 대응하는 각 OpenAL 함수마다 하나의 MATLAB 래퍼 M-파일을 제공합니다. 이 래퍼 파일은 OpenAL에 대한 C 언어 인터페이스를 구현하는 전용 MEX 파일(`moalcore`)을 호출합니다. MATLAB OpenAL 명령의 구문은 MATLAB 설계상 불가피한 몇 가지 작은 예외를 제외하면 C 버전과 거의 동일합니다:

1. 반환값은 C처럼 우변 인자로 전달되는 대신 MATLAB 스타일로 호출의 좌변 인자로 반환됩니다.

   예: C 언어 호출 `alGetIntegerv(GLenum pname, GLint* params);`는 `'params'`가 `alGetIntegerv`의 반환 인자이므로 MATLAB에서는 `params = alGetIntegerv(pname);`가 됩니다.

2. 인자를 받지 않는 명령에는 빈 괄호를 붙이지 않습니다(MATLAB이 이를 허용하지 않기 때문입니다).

   예: C 언어 호출 `alEnd();`는 MATLAB에서 `alEnd;`가 됩니다.

3. 모든 AL, ALU, ALC 상수는 `AL_` 대신 `AL.` 접두사로 시작합니다. 예: `AL_TRUE`는 `AL.TRUE`가 됩니다.

   AL 상수를 사용하려는 각 하위 루틴(subroutine)은 변수 `AL`을 전역(global)으로 정의해야 합니다. 예시:

   ```matlab
   function myOpenALSubroutine()
   global AL; % AL 변수를 전역으로 정의합니다.
   ...함수의 나머지 구현...
   return;
   ```

   ALC 상수를 사용하려면 `'global ALC'` 선언도 필요합니다.

4. 주 MATLAB 스크립트나 M-파일에서 [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md); 함수를 호출해야 합니다. 이 명령은 OpenAL for Matlab 툴박스를 초기화하고 Psychtoolbox가 Matlab-OpenAL 및 다른 OpenAL 툴박스와 원활하게 동작하도록 설정합니다.

### 서드파티 OpenAL MEX 파일 지원 (Support for 3rd party OpenAL MEX-Files)

"속도가 필요한" 경우 C 프로그래밍 언어로 OpenAL 알고리즘을 작성하고 MATLAB-MEX 파일로 컴파일할 수도 있습니다. MEX 파일에는 ANSI C 코드와 OpenAL 호출만 섞어 작성하면 되며, OpenAL 렌더링 컨텍스트(rendering context)를 설정하는 코드는 넣지 않습니다. [InitializeMatlabOpenAL](InitializeMatlabOpenAL.md); 함수만 호출하면 됩니다. 이 호출 이후에는 오디오 장치가 설정되고 연결된 OpenAL 렌더링 컨텍스트가 활성화됩니다. MEX 파일 안의 모든 명령은 해당 렌더링 컨텍스트에 적용됩니다.

서로 다른 운영체제(OS-X, Windows, Linux) 간에 이식 가능한 OpenAL MEX 파일을 작성하려는 경우 `'Psychtoolbox/PsychSound/MOAL/source'`를 참고하여 방법을 확인하십시오. 이 폴더에는 자체 `moalcore` MEX 파일의 소스 코드와 Makefile이 들어 있습니다.

### 알려진 제약 사항 (KNOWN LIMITATIONS)

작성한 코드에 따라 MATLAB에서의 렌더링 속도는 동일한 코드를 C나 C++에서 실행할 때보다 약간 느릴 수 있습니다. 이는 MATLAB을 사용할 때 치러야 하는 대가이지만, 추상화 계층이 매우 얇기 때문에 대부분의 애플리케이션은 실질적인 영향을 받지 않습니다.

일부 OpenAL 확장 함수는 자동 생성할 수 없어 래퍼를 수동으로 작성해야 하므로 아직 툴박스에 구현되지 않았습니다. 목표는 OpenAL API에 대해 충분한 지원을 제공하는 것이지만 모든 함수를 마무리하는 데는 시간이 다소 걸릴 수 있습니다.

향후 해소될 이러한 제약 외에도 운영체제와 사운드 하드웨어에 의해 부과되는 제약이 있습니다.

OpenAL 함수 지원 여부는 사운드 하드웨어마다 다르므로, 최신·최고의 OpenAL 함수를 사용하려면 최신·최고의 사운드 하드웨어를 구매하여 설치해야 합니다.

저사양 하드웨어와 고사양 하드웨어 간의 전형적인 제약 사항은 다음과 같습니다:

- 동시에 재생할 수 있는 사운드 소스(source) / 채널 수
- 수행할 수 있는 오디오 처리의 복잡도
- 사운드 처리에서의 지연 시간(latency)
- 3D 공간 오디오 렌더링의 품질

### 구성 내용 (CONTENTS)

- 지원되는 모든 OpenAL 저수준 함수는 `'Psychtoolbox/PsychSound/MOAL/wrap/'` 폴더에서 찾을 수 있습니다. 접두사 `_`가 붙은 함수는 아직 구현되지 않았습니다.
- 고수준 보조 함수(helper functions)는 `'Psychtoolbox/PsychSound/'` 및 그 하위 폴더에서 찾을 수 있습니다.
- 데모는 `'Psychtoolbox/PsychDemos/SoundDemos'`에서 찾을 수 있습니다.

OpenAL에 관한 수많은 문서, 튜토리얼, 코드 샘플 및 소식은 다음 링크에서 찾을 수 있습니다:

https://www.openal.org

GNU/Linux에서 일반적으로 사용되며 유연한 HRTF 기반 사운드 렌더링 등 많은 고급 기능을 확장(extension)으로 구현한 FOSS 오픈소스 소프트웨어 구현체는 다음에서 찾을 수 있습니다:

https://openal-soft.org

OpenAL을 구글링하는 것도 좋은 방법입니다.

즐겁게 사용하십시오!

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/Contents.m`
