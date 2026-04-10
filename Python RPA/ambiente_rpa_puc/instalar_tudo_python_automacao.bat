@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
color 0A

echo ============================================================
echo    INSTALADOR COMPLETO PYTHON + PANDAS + AUTOMACAO WEB
echo ============================================================
echo.
echo Este arquivo vai:
echo  1. Criar ambiente virtual .venv
echo  2. Instalar bibliotecas de automacao e web scraping
echo  3. Instalar navegadores do Playwright
echo  4. Testar se os imports funcionam
echo.
pause

cd /d "%~dp0"

echo.
echo [1/8] Verificando Python...
where py >nul 2>&1
if %errorlevel%==0 (
    set "PY_CMD=py -3"
) else (
    where python >nul 2>&1
    if %errorlevel%==0 (
        set "PY_CMD=python"
    ) else (
        echo.
        echo ERRO: Python nao encontrado neste computador.
        echo Instale o Python e marque a opcao "Add Python to PATH".
        echo Download: https://www.python.org/downloads/
        echo.
        pause
        exit /b 1
    )
)

%PY_CMD% --version
if errorlevel 1 (
    echo ERRO: nao foi possivel executar o Python.
    pause
    exit /b 1
)

echo.
echo [2/8] Criando ambiente virtual .venv...
if exist ".venv" (
    echo Ambiente .venv ja existe. Aproveitando o ambiente atual.
) else (
    %PY_CMD% -m venv .venv
    if errorlevel 1 (
        echo ERRO ao criar o ambiente virtual.
        pause
        exit /b 1
    )
)

echo.
echo [3/8] Ativando ambiente virtual...
call ".venv\Scripts\activate.bat"
if errorlevel 1 (
    echo ERRO ao ativar o ambiente virtual.
    pause
    exit /b 1
)

echo.
echo [4/8] Atualizando instaladores base...
python -m pip install --upgrade pip setuptools wheel
if errorlevel 1 (
    echo ERRO ao atualizar pip, setuptools e wheel.
    pause
    exit /b 1
)

echo.
echo [5/8] Instalando pacotes principais...
python -m pip install ^
    pandas ^
    numpy ^
    requests ^
    beautifulsoup4 ^
    lxml ^
    selenium ^
    webdriver-manager ^
    playwright ^
    undetected-chromedriver ^
    scrapy ^
    openpyxl ^
    xlsxwriter ^
    python-dotenv ^
    fake-useragent ^
    jupyter ^
    notebook ^
    ipykernel ^
    matplotlib ^
    pyautogui ^
    pyperclip
if errorlevel 1 (
    echo ERRO ao instalar os pacotes Python.
    pause
    exit /b 1
)

echo.
echo [6/8] Instalando navegadores do Playwright...
python -m playwright install
if errorlevel 1 (
    echo AVISO: Falhou a instalacao dos navegadores do Playwright.
    echo O restante do ambiente pode estar funcionando normalmente.
)

echo.
echo [7/8] Registrando kernel do Jupyter...
python -m ipykernel install --user --name=python_automacao --display-name "Python Automacao"
if errorlevel 1 (
    echo AVISO: nao foi possivel registrar o kernel do Jupyter.
)

echo.
echo [8/8] Testando imports...
(
    echo import sys
    echo print("Python OK:", sys.version)
    echo import pandas as pd
    echo import numpy as np
    echo import requests
    echo from bs4 import BeautifulSoup
    echo import lxml
    echo import selenium
    echo import scrapy
    echo import openpyxl
    echo import xlsxwriter
    echo import matplotlib
    echo import dotenv
    echo import fake_useragent
    echo import pyautogui
    echo import pyperclip
    echo print("Todos os imports principais funcionaram com sucesso.")
) > "%temp%\teste_python_automacao.py"

python "%temp%\teste_python_automacao.py"
if errorlevel 1 (
    echo.
    echo ERRO: algum import falhou.
    echo Tente fechar e abrir o terminal novamente e rode o arquivo outra vez.
    pause
    exit /b 1
)

del "%temp%\teste_python_automacao.py" >nul 2>&1

echo.
echo ============================================================
echo              AMBIENTE INSTALADO COM SUCESSO
echo ============================================================
echo.
echo Para ativar depois, use este comando dentro da pasta do projeto:
echo.
echo     .venv\Scripts\activate

echo.
echo Para testar o pandas no terminal:
echo.
echo     python -c "import pandas as pd; print(pd.__version__)"

echo.
echo Para abrir notebook/jupyter depois:
echo.
echo     jupyter notebook

echo.
pause
endlocal
