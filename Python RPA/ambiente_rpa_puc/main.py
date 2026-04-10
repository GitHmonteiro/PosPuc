import requests
import pandas as pd

HTML = "https://www.goofish.com/personal?spm=a21ybx.item.itemHeader.1.3cdc3da6TWvOKI&userId=391299371"

cabecalho_requisicao = {'User-Agent':'Brave'}

response = requests.get(HTML, headers=cabecalho_requisicao)
if response.status_code==200:
    html = response.text
    df_mercado = pd.read_html(html)[0]
    
else:
    print(f'Erro ao solicitar o acesso. Erro: {response.status_code}')
    
    pd.read_html(HTML, header=[0])
    
df_mercado
