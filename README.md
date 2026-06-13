# 🦊 01. GitHub Actions – CI 자동화

## 🎯 학습 목표
- git push 한 번에 Docker 이미지 자동 빌드 & DockerHub 푸시
- Secrets 안전하게 등록
- SHA 태그 전략으로 롤백 가능한 이미지 관리

## ✅ 사전 체크리스트
- GitHub 계정 + PAT (scope: repo, workflow)
- DockerHub 계정 + Access Token
- git CLI 설치

## 🚀 사용법 5단계
1. DockerHub 토큰 발급 (Settings → Security → New Access Token)
2. GitHub PAT 발급 (Developer settings → Tokens classic)
3. Secrets 등록 (DOCKERHUB_USERNAME, DOCKERHUB_TOKEN)
4. 로컬 빌드 검증: bash test-local.sh
5. git push → Actions 탭 확인

## 🚨 자주 하는 실수
- 토큰을 yml 에 직접 적기
- workflow 파일 경로 오류 (.github/workflows/build.yml)
- DockerHub 아이디 대문자
- actions 버전 미지정
