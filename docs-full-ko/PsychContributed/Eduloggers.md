# Eduloggers — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eduloggers
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eduloggers — Edulogger 장치 접근 함수 모음](../../docs/PsychContributed/Eduloggers.md)

---

##### > Psychtoolbox > PsychContributed > Eduloggers

`Psychtoolbox:PsychContributed:Eduloggers`

Neulog(https://neulog.com)의 Edulogger 장치를 사용하기 위한 간단하면서도 잠재적으로 유용한 Edulogger 함수들을 모아 둔 폴더입니다.

Todd Parsons(https://github.com/TEParsons)가 MIT 라이선스로 기여했습니다. Psychtoolbox 기여 형식에 맞추기 위해 Mario Kleiner가 일부 수정을 가했습니다.

이 파일들은 완성도를 보장하지 않는 "있는 그대로(as is)" 제공되며, 릴리스 시점까지 Todd의 회신이 없었고 Mario에게 적절한 테스트를 위한 Edulogger 장비가 없었기 때문에 여기에 포함된 버전에 대해 Mario와 Todd 모두 어떠한 테스트도 수행하지 않았습니다. 이것이 이 파일들이 적절히 테스트되고 유지보수되는 코드가 들어가는 `PsychHardware` 폴더 대신 `PsychContributed` 폴더에 위치한 이유입니다. **본인 책임하에 사용하십시오. 이 코드는 공식 지원되지 않습니다!**

원본 코드는 다음 풀 리퀘스트에서 확인할 수 있습니다:
https://github.com/Psychtoolbox-3/Psychtoolbox-3/pull/526

Edulogger API 문서는 다음 주소에서 확인할 수 있습니다:
https://neulog.com/wp-content/uploads/2014/06/NeuLog-API-version-7.pdf

이 코드는 Psychtoolbox/Octave/MATLAB이 실행 중인 로컬 호스트에서 Edulogger API 서버가 동작하고 있다면 Linux, Windows, macOS에서 작동할 수 있습니다. MATLAB R2014b 이상 및 GNU/Octave 6.0 이상에서 지원하는 `webread()` 함수가 필요합니다.

- `EdulogRun`: Edulogger를 실행하고 수집된 데이터를 반환합니다.
- `EdulogPlot`: `EdulogRun()`이 반환한 데이터를 그래프로 그립니다.
- `EdulogTest`: `EdulogRun`과 `EdulogPlot`에 대한 간단한 정상 동작 테스트입니다.
- `EdulogClapTest`: `EdulogRun`과 `EdulogPlot`에 대한 더 복잡한 테스트입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/Eduloggers/Contents.m`
