#! /usr/bin/env groovy

pipeline {
  agent { label 'docker' }

  environment {
    // Make sure we're ignoring any override files that may be present
    COMPOSE_FILE = "docker-compose.yml"
  }

  stages {
    stage('Build') {
      steps {
        dockerCacheLoad(image: 'tests')
        sh 'docker-compose build --pull'
      }
    }
    stage('Test') {
      steps {
        sh 'docker-compose run --rm -T tests'
      }
    }
    stage('Deploy') {
      when {
        allOf {
          expression { GERRIT_BRANCH == "main" }
          environment name: "GERRIT_EVENT_TYPE", value: "change-merged"
        }
      }
      steps {
        lock( // only one build enters the lock
          resource: "${env.JOB_NAME}" // use the job name as lock resource to make the mutual exclusion only for builds from the same branch/tag
        ) {
          withCredentials([string(credentialsId: 'rubygems-rw', variable: 'GEM_HOST_API_KEY')]) {
            sh 'docker-compose run -e GEM_HOST_API_KEY --rm -T tests /bin/bash -lc "./bin/publish.sh"'
          }
        }
      }
    }
  }

  post {
    success {
        dockerCacheStore(image: 'tests')
    }
    cleanup {
      sh 'docker-compose down --remove-orphans --rmi all'
    }
  }
}
