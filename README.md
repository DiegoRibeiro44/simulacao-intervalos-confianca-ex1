# Simulação de Intervalos de Confiança — Exercício 1

Projeto em **R** derivado do trabalho final da disciplina, focado na cobertura de intervalos de confiança para a média de uma normal com variância conhecida.

## Problema resolvido

Simular 100 amostras de tamanho 150 da distribuição `N(4, 9)` e avaliar quantos intervalos de confiança de 95% contêm a média verdadeira.

## O que o script entrega

- base simulada com média amostral e limites do intervalo por repetição;
- exportação em CSV (e em `.xlsx`, se o `openxlsx` estiver instalado);
- gráfico de cobertura e um resumo em texto.

## Stack

- R (>= 4.0)
- openxlsx (**opcional** — apenas para exportar `.xlsx`; o script funciona sem ele)

## Estrutura

```text
simulacao-intervalos-confianca-ex1/
├── README.md
├── packages.R
├── data/
│   ├── raw/
│   │   └── base_ex1_original.xlsx   # artefato original do trabalho (referência, versionado)
│   └── processed/                   # base_ex1.csv / .xlsx (gerado)
├── outputs/
│   ├── graf_ex1_original.png        # artefato original (referência, versionado)
│   ├── graf_ex1.png                 # gerado
│   └── resumo_ex1.txt               # gerado
└── src/
    └── simulacao_ic_ex1.R
```

## Dados

Não há dados de entrada: o script **simula tudo** (`set.seed(123)` garante reprodutibilidade).
Os arquivos com sufixo `_original` são cópias do trabalho original, mantidas como referência e versionadas.

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/simulacao_ic_ex1.R
```

Para habilitar a exportação `.xlsx` (opcional): `install.packages("openxlsx")`.

## Resultado esperado

- `data/processed/base_ex1.csv` (e `base_ex1.xlsx`, se `openxlsx`);
- `outputs/graf_ex1.png` — cobertura dos intervalos;
- `outputs/resumo_ex1.txt` — cobertura percentual (próxima de 95%).

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
