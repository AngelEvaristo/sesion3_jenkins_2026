pipeline {
    agent {
        label 'windowsslave'
    }

    parameters {
        choice(name: 'BRANCH', choices: ['main','develop'], description: 'seleccionar rama')
        booleanParam(name: 'RUNTEST', defaultValue: false, description: 'Ejecucion de pruebas')
    }
    
    environment {
        DOTNET_VERSION = "9.0"
    }
    
    stages {
        stage('Clone from github'){
            steps {
                checkout scmGit(branches: [[name: "*/${params.BRANCH}"]], extensions: [], userRemoteConfigs: [[credentialsId: 'AEGITHUB', url: 'https://github.com/AngelEvaristo/sesion3_jenkins_2026.git']])
            }
        }
        stage('Prepara entorno'){
            steps {
                script {
                    echo " Validando versiones de dotnet"
                    bat """
                        dotnet --version 
                    """
                }
            }
        }
        stage('Restaurar paquetes'){
            steps{
                bat 'dotnet restore'
            }
        }
        stage('Compilacion de aplicaion'){
            steps{
                bat 'dotnet build --configuration Release'
            }
        }
        stage('Ejeucion de test'){
            when {
                expression { params.RUNTEST }
            }
            steps{
                bat 'dotnet test --verbosity normal'
            }
        }
        stage ('Publicacion de artefacto'){
            steps{
                bat 'dotnet publish --configuration Release --output publish'
                archiveArtifacts artifacts: 'publish/**', followSymlinks: false
            }
        }
    }
}