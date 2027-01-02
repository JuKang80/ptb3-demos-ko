# EyelinkToolbox — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkToolbox
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkToolbox — SR-Research EyeLink 시선 추적 툴박스 개요](../../docs/PsychHardware/EyelinkToolbox.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox

`EyelinkToolbox`

`EyelinkToolbox`는 MATLAB과 Octave에서 안구 운동 실험을 만들고 SR-Research사의 Eyelink(c) 시선 추적기(gazetracker, https://www.eyelinkinfo.com/)를 제어하는 데 사용할 수 있습니다.

이 툴박스는 `PsychToolbox`(https://www.psychtoolbox.org/)에 통합되어 있습니다.

Eyelink 시선 추적기에 대한 인터페이스를 제공합니다.

`PsychToolBox`와 매우 유사한 방식을 따르며, 그래픽과 사운드를 위해 `PsychToolBox`가 제공하는 함수들을 사용합니다.

### 사용 시작하기

`EyelinkToolbox`는 여러 개의 M 파일과 하나의 MEX 파일로 구성되어 있습니다. `EyelinkToolbox`의 핵심은 `Eyelink`라는 MEX/DLL 파일입니다. `EyelinkToolbox`는 `PsychToolBox`에서 제공하는 `SCREEN` MEX/DLL 함수와 동일한 방식을 사용합니다. C에서 사용할 수 있는 대부분의 Eyelink 함수가 MATLAB에서도 제공됩니다. 또한 `EyelinkToolbox`는 시선 추적 프로그램 작성을 단순화해 주는 여러 래퍼(wrapper) 함수를 제공합니다. `EyelinkToolbox`의 주요 기능은 여러 데모에서 시연됩니다. `EyelinkToolbox`를 처음 접한다면 데모부터 살펴보는 것이 좋습니다.

Eyelink를 사용하려면 SR-Research 웹사이트의 지원(Support) 섹션(위 주소 참고)에서 다운로드할 수 있는 SR-Research 런타임 라이브러리도 함께 설치해야 합니다.

사용 가능한 모든 함수의 전체 목록을 보려면 명령 창(command window)에 `"Eyelink"`를 입력합니다. 특정 Eyelink 함수에 대한 설명을 보려면 명령 뒤에 물음표 `"?"`를 붙입니다. 예를 들어 `'Initialize'` 함수의 도움말을 보려면 다음 두 가지 동등한 형식 중 하나를 입력합니다.

```matlab
Eyelink('Initialize?')
Eyelink Initialize?
```

### `EyelinkToolbox` 폴더 구성

- `Contents.m`: 이 파일입니다.
- `Changes.m`: `EyelinkToolbox`의 변경 사항을 기록한 파일입니다.
- `EyelinkBasic`: Eyelink MEX 파일과 툴박스의 핵심 기능을 제공하는 M 파일 모음입니다.
- `EyelinkDemos`: `EyelinkShortDemos`는 시작하기에 가장 좋은 곳으로, 비교적 간단한 데모들을 포함하고 있습니다. `SR-Research Demo` 폴더에는 조금 더 정교한 예제가 들어 있습니다. `BRMIC` 폴더에는 BRMIC에 실린 `EyelinkToolbox` 논문(Cornelissen, Peters and Palmer 2002)에 제시된 원본 예제가 들어 있습니다. 여러 면에서 구식이 되었지만 역사적 보존을 위해 툴박스에 남겨 두었습니다.
- `EyelinkOneLiners`: 필수적이지 않은 보조 기능을 제공하는 편리한 루틴들입니다.

이 툴박스를 개선하는 데 도움이 될 만한 의견이나 제안을 환영합니다. 필요한 특정 함수가 아직 빠져 있다면 알려 주시기 바라며, 다음 릴리스에 반영할 수 있도록 노력하겠습니다. 직접 함수를 추가하거나 수정한 경우에는 수정된 코드를 보내 주시기 바랍니다. 버그를 발견했다고 생각되면 알려 주시기 바라며, 버그를 재현하는 최소 길이의 프로그램을 함께 제공해 주시면 큰 도움이 됩니다. 이 프로젝트의 C 소스 코드에 관심이 있다면 `PsychToolbox`(https://www.psychtoolbox.org/)의 소스 코드에 포함되어 있습니다.

### Eyelink Toolbox 사용 시 인용 방법

연구에 이 툴박스를 사용했다면 `EyelinkToolbox` 논문도 함께 인용해 주시면 대단히 감사하겠습니다. 다음과 같은 형식으로 작성할 수 있습니다.

> We wrote our experiments in Matlab, using the Psychophysics and Eyelink Toolbox extensions (Kleiner 2007; Brainard, 1997; Pelli, 1997; Cornelissen, Peters & Palmer, 2002; see https://psychtoolbox.org).

참고 문헌:

- Kleiner M, Brainard D, Pelli D, 2007, "What's new in Psychtoolbox-3?" Perception 36 ECVP Abstract Supplement.
- Brainard, D. H. (1997) The Psychophysics Toolbox, Spatial Vision 10:433-436.
- Cornelissen, F.W., Peters. E., Palmer, J. (2002). The Eyelink Toolbox: Eye tracking with MATLAB and the Psychophysics Toolbox. Behavior Research Methods, Instruments & Computers, 34, 613-617.
- Pelli, D. G. (1997) The `VideoToolbox` software for visual psychophysics: Transforming numbers into movies, Spatial Vision 10:437-442.

이 툴박스는 Eyelink 시선 추적기 제조사인 SR-Research(https://www.eyelinkinfo.com)의 적극적인 지원과 공동 개발로 유지되고 있습니다. 관련 문의는 SR-Research에 직접 연락할 수 있습니다. 다만 다른 사용자에게도 도움이 될 만한 문제라면 SR-Research에서도 함께 모니터링하는 `PsychToolbox` 메일링 리스트에 질문을 올려 주시기 바랍니다.

`EyelinkToolbox`와 그 소스 코드의 저작권은 Enno Peters, Frans Cornelissen, John Palmer에게 있습니다. 일부 기여 함수의 추가 저작권은 SR-Research 및 해당 함수의 개별 개발자에게 있습니다.

저자 목록은 `"Eyelink"` 또는 `Eyelink('Version')`을 입력하여 확인할 수 있습니다. 이 툴박스는 MIT 라이선스 조건에 따라 자유롭게 사용 및 재배포할 수 있습니다. 정확한 라이선스 전문은 모든 Psychtoolbox-3 설치 루트 폴더의 `License.txt`에 포함되어 있습니다.

원저자 면책 고지(Disclaimer): 이 툴박스의 사용으로 인해 발생하거나 발생한 것으로 보이는 어떠한 손해에 대해서도 저자들은 책임을 지지 않습니다. 사용에 따른 위험은 본인이 부담합니다.

Frans W. Cornelissen
2010년 7월 22일
이메일: f.w.cornelissen@med.umcg.nl

Enno Peters, Frans Cornelissen, John Palmer
Groningen, 2002-11-27

관련 항목: `SR-RESEARCHDEMOS`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/Contents.m`
