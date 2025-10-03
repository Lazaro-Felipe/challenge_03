@echo off
echo ========================================
echo    ServeRest API - Testes Automatizados
echo ========================================
echo.

echo [INFO] Verificando dependencias...
pip show robotframework >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Robot Framework nao encontrado!
    echo [INFO] Instalando dependencias...
    pip install -r requirements.txt
)

echo [INFO] Executando testes automatizados...
echo.

robot --outputdir results --loglevel INFO tests/

echo.
echo ========================================
echo           Execucao Finalizada
echo ========================================
echo.
echo Relatorios gerados em: results/
echo - log.html     (Log detalhado)
echo - report.html  (Relatorio visual)
echo - output.xml   (Dados estruturados)
echo.
pause