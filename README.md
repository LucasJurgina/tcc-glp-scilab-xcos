# Modelagem do enchimento e do resfriamento de um reservatório de GLP

Material computacional do TCC de **Lucas Jurgina Mendes**, Engenharia Elétrica, Universidade Católica de Pelotas. O estudo compara sintonias de PID na planta nominal, simula o inventário volumétrico em uma batelada e modela a temperatura média do conjunto reservatório–GLP durante a aspersão de água.

## Executar os ensaios

Abra `simulacao/reproduzir.sce` no editor do Scilab e execute o arquivo completo. Em seguida, execute `simulacao/conferir_modelos.sce` para calcular as respostas com os parâmetros que constam nos diagramas SSP. Ambos foram executados no Scilab 2026.0.1. Os roteiros escrevem os CSV no diretório em que se encontram. Os arquivos incluem os dados calculados, com vírgula entre campos, ponto decimal e sem cabeçalho.

| Arquivo em `simulacao/` | Conteúdo |
| --- | --- |
| `ganhos.csv` | Uma sintonia por linha, com as colunas Kp, Ki e Kd |
| `nominal.csv` | Tempo em segundos e três respostas ao degrau de 85% |
| `batelada.csv` | Tempo, referência, três inventários e três aberturas de válvula |
| `convergencia.csv` | Inventários aos 75 e 120 minutos com passo de 0,5 s |
| `termico.csv` | Tempo e temperaturas para efetividades 1,00, 0,75 e 0,50 |
| `parametros.csv` | Constantes de sintonia e de troca térmica na ordem indicada no apêndice |
| `ssp_pid.csv` | Tempo e saídas para os dois ajustes gravados nos SSP, completo e reduzido |
| `ssp_termico.csv` | Tempo e temperatura calculada com o atraso e a constante de tempo do SSP |

Nas tabelas com três sintonias, a ordem é Ziegler–Nichols, Cohen–Coon e Cohen–Coon a 7,5%. Os tempos das séries estão em segundos. Inventários, aberturas e respostas nominais são expressos em porcentagem de suas escalas. As temperaturas estão em °C.

## Diagramas Xcos

Os arquivos em `simulacao/modelos/` são os pacotes SSP originais com nomes de distribuição. O metadado de geração registra Scilab 2027.0.0. Abra-os no Xcos com suporte ao formato SSP. Os títulos internos dos dois diagramas PID estão trocados. Os valores nos blocos e suas ligações permitem distingui-los.

| Pacote | Parâmetros gravados |
| --- | --- |
| `cohen_coon_completo.ssp` | Kp = 2,91378, Ki = 0,70463, Kd = 1,86464 |
| `cohen_coon_reduzido.ssp` | Kp = 0,21853, Ki = 0,05285, Kd = 0,13985 |
| `resfriamento.ssp` | Atraso de 55 s, constante de tempo de 6.367 s e temperatura inicial de 40 °C |

O coeficiente de s² no denominador dos SSP é 20,5. O roteiro das tabelas do TCC usa 22,5. No ensaio nominal da monografia, o ajuste reduzido tem pico de 88,14% da escala. A transcrição das equações do SSP correspondente resulta em 86,05%. O inventário final da batelada com esse ajuste, 90,93%, pertence a outro ensaio, com abertura limitada e sem retirada de produto.

O arquivo `apendice.tex` contém os dois roteiros completos, o dicionário dos CSV e a identificação dos modelos. No projeto Overleaf da monografia, ele pertence à pasta `capitulos/` e é incluído depois de `\appendix`.

