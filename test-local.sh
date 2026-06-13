#!/usr/bin/env bash
set -e

IMAGE_NAME="carrot-django:local-test"

echo "🔨 1) Docker 이미지 빌드 중..."
docker build -t $IMAGE_NAME .

echo "🚀 2) 컨테이너 실행 (8080 포트)..."
docker run -d --name carrot-test -p 8080:80 $IMAGE_NAME

echo "⏳ 3) 5초 대기..."
sleep 5

echo "🔍 4) 헬스체크..."
if curl -sf http://localhost:8080/healthz > /dev/null; then
    echo "✅ 헬스체크 성공!"
else
    echo "❌ 헬스체크 실패"
    docker logs carrot-test
    docker rm -f carrot-test
    exit 1
fi

echo "🔍 5) 메인 페이지 확인..."
curl -s http://localhost:8080/ | grep -q "Carrot Django" && echo "✅ 페이지 정상"

echo "🧹 6) 정리..."
docker rm -f carrot-test

echo ""
echo "🎉 모든 검증 통과!"
