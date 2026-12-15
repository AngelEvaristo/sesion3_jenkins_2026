@Library('shared-library-2026@main') _

pipeline {
    agent any

    parameters {
        choice(name: 'BRANCH', choices: ['main','develop'], description: 'seleccionar rama')
        booleanParam(name: 'RUNTEST', defaultValue: false, description: 'Ejecucion de pruebas')
    }
    
    environment {
        DOTNET_VERSION = "9.0"
    }
    stages {
        stage('Restore Dependencies') {
            steps {
                dotnetrestore solution: 'MyMinimalApi.sln'
            }
        }
        stage('Build') {
            steps {
                dotnetbuild solution: 'MyMinimalApi.sln', configuration: 'Release'
            }
        }
        stage('Test') {
            steps {
                dotnettest solution: 'MyMinimalApi.sln', configuration: 'Release'
            }
        }
        stage('Publish') {
            steps {
                dotnetpublish solution: 'MyMinimalApi.sln', configuration: 'Release', outputdir: 'publish'
                archiveArtifacts artifacts: 'publish/**', fingerprint: true
            }
        }
    }
    
    // stages {
    //     stage('Load remote pipeline') {
    //         steps {
    //             script {
    //                 dir('sesion4_jenkins_remote'){checkout([$class: 'GitSCM', branches: [[name: '*/main']], userRemoteConfigs: [[url: 'https://github.com/AngelEvaristo/sesion4_jenkins_remote.git', credentialsId: 'AEGITHUB']]]) }
    //                 def buildandtest = load 'sesion4_jenkins_remote/pipelines/buildandtest.groovy'
    //                 buildandtest.call('jenkins_test_sesion4') 
    //             }
    //         }
    //     }    
    // }
}