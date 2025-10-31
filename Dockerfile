# 1. 베이스 이미지 선택: Ruby 3.2.0이 설치된 가벼운 리눅스에서 시작
FROM ruby:3.2.0-slim

# 2. 필수 시스템 라이브러리 설치 (Node.js, Yarn, PostgreSQL 클라이언트 등)
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev postgresql-client nodejs yarn git

# 3. 컨테이너 안의 작업 디렉토리 설정
WORKDIR /app

# 4. Gemfile을 먼저 복사하여 Gem 설치 (Docker 빌드 캐시 최적화)
COPY Gemfile Gemfile.lock ./
RUN bundle install

# 5. 프로젝트의 모든 파일을 컨테이너 안으로 복사
COPY . .

# 6. 외부에서 접속할 수 있도록 3000번 포트 개방
EXPOSE 3000

# 7. 컨테이너가 시작될 때 실행할 기본 명령어 설정
CMD ["rails", "s", "-b", "0.0.0.0"]