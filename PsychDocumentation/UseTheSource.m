% UseTheSource - Psychtoolbox 소스 코드에 접근하는 방법.
%
% Psychtoolbox의 C 언어 모듈(즉, Screen, WaitSecs, GetSecs, PsychHID, ... 등과 같은 MEX 파일
% 확장 기능)에 대한 소스 코드에 관심이 있다면 다음 절차를 따르세요.
%
% Psychtoolbox 소스 코드는 GitHub의 Git 코드 저장소에 보관되어 있습니다.
%
% 소스 코드를 다운로드하려면:
%
% 1. OS-X 또는 Linux에서 Unix 터미널 창을 열거나 M$-Windows에서 NT 명령 셸을 여세요.
%
% 2. svn 명령줄 도구를 사용하여 소스 코드를 다운로드하세요. OS-X 또는 Linux에서는 svn 도구가 보통 /usr/local/bin
%    디렉터리에 저장되어 있으므로 PATH에 추가하는 것이 좋습니다. Windows에서는 svn 클라이언트가 이미 %PATH%에 있을
%    것입니다.
%
% 3. 다음 명령은 전체 PTB 배포판의 현재 개발 브랜치를 하위 디렉터리 /Users/kleinerm/MyPTB로 다운로드합니다:
%
%    svn checkout https://github.com/Psychtoolbox-3/Psychtoolbox-3/ /Users/kleinerm/MyPTB/
%
%    이 명령은 대신 전체 'beta' 배포판을 다운로드하며, 이는 가장 최근의 공식적이고 테스트된 정식 릴리스에 해당합니다:
%
%    svn checkout https://github.com/Psychtoolbox-3/Psychtoolbox-3/branches/beta/ /Users/kleinerm/MyPTB/
%
%    /Users/kleinerm/MyPTB 폴더 안에는 다음과 같은 하위 폴더가 있습니다:
%
%    Psychtoolbox/   -- 일반 Psychtoolbox 폴더.
%    PsychPython/    -- Python에서 Psychtoolbox의 일부를 사용하기 위한 코드.
%    managementools/ -- PTB 릴리스를 관리하기 위한 기타 스크립트.
%    PsychSourceGL/  -- Psychtoolbox의 C 소스 코드.
%
%    PsychSourceGL 안에는 Psychtoolbox의 내부 동작을 이해하거나 수정하는 데 필요한 모든 것이 있습니다. 단, 용기와
%    인내심이 충분해야 합니다 ;-)
%
%    앞서 언급했듯이, 툴박스 자체는 여러 브랜치로 나뉘어 있습니다:
%
%    trunk  - 현재 개발 중인 코드입니다. 특정 시점에 컴파일되고 작동할 수도 있고 그렇지 않을 수도 있으며, 일관성이 있을 수도
%             있고 없을 수도 있습니다. 개발자와 초기 테스터 전용입니다! GitHub Git "master" 브랜치를 보여줍니다.
%
%    beta   - 'trunk'에서 파생된, 현재 'beta' 릴리스에 해당하는 소스 코드입니다. 어느 정도 테스트를 거쳤으므로 일반
%             사용자가 사용해야 하는 버전입니다.
%
%    Matlab 또는 Octave에서 "PsychtoolboxVersion" 명령을 입력하면 현재 설치된 PTB 배포판의 버전
%    유형(trunk 또는 beta)과 SVN 리비전 번호를 알려줍니다. 이를 통해 GIT/SVN 저장소에서 해당 코드를 찾을 수 있습니다.
%
%    저장소에서는 코드만 다운로드할 수 있다는 점을 유의하세요. PTB 개발에 참여하고 싶다면
%    Mario Kleiner 또는 David Brainard에 연락해 지침을 받으세요. 본격적인 작업을 하려면 Git에 익숙해지세요.
%
%    현재 개발 상황에 대한 더 최신 정보는 GitHub에서 확인할 수 있으며, 여기에 마스터(master)와
%    실험적(experimental) 브랜치가 있습니다. C 코드 개발이나 소프트웨어의 다른 복잡한 부분에 기여할 의사가 있다면
%    Subversion 대신 git을 사용해야 하며, GitHub에 있는 git 저장소에서 작업하게 됩니다.
%
%    소스 코드의 상당 부분에는 MIT 라이선스가 적용됩니다. 그러나 라이선스가 다른 서드파티 소스 코드, 라이브러리, SDK 또는 도구도
%    포함되어 있습니다. 자세한 내용은 Psychtoolbox 루트 폴더의 License.txt 파일을 참고하세요. 일부 파일에는 자체
%    라이선스 정보가 들어 있으며, 특히 Psychtoolbox/PsychContributed 폴더와
%    PsychSourceGL/Cohorts/ 폴더에 있는 파일이 그러합니다. 파일에 별도의 라이선스가 명시되어 있지 않다면
%    Psychtoolbox/License.txt 파일에서 라이선스를 찾을 수 있습니다. 그 밖의 경우에는 대개 MIT 라이선스가
%    적용됩니다.
%
%    행운을 빕니다. 그리고 "소스를 활용하세요"(마스터 요다).
%
