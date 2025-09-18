pipeline {
  agent any
  options { timestamps() }

  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { sh 'mvn -q -B -DskipTests=true clean package' }
    }
    stage('Unit Tests') {
      steps { sh 'mvn -q -B -DskipTests=false -DfailIfNoTests=false test' }
      post { always { junit 'target/surefire-reports/*.xml' } }
    }
    stage('Integration Tests') {
      steps { sh 'mvn -q -B -DskipTests=false -DfailIfNoTests=false verify' }
      post { always { junit 'target/failsafe-reports/*.xml' } }
    }
    stage('Archive Artifacts') {
      steps { archiveArtifacts artifacts: 'target/*.jar', fingerprint: true }
    }
  }
  post {
    success { echo 'Pipeline OK ✅' }
    failure { echo 'Pipeline FAILED ❌' }
  }
}
