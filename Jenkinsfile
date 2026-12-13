pipeline {
    agent any // 어떤 서버에서든 실행 가능

    tools {
        maven 'maven 3.9.12' // Jenkins Tools에 설치된 Maven 버전
    }

    environment {
        // 환경 변수 설정
    }

    stages {
        stage('Git Checkout') {
            steps {
                // Jenkins가 연결된 Git 저장소에서 최신 코드 체크아웃
                checkout scm // Git 저장소에서 소스 코드 체크아웃
            }
        }
    }
}