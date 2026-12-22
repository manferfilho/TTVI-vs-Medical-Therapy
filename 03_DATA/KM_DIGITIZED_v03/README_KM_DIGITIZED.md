# KM_DIGITIZED_v01 — curvas de Kaplan-Meier digitalizadas (coordenador, 2026-08-17)

Conteúdo: 32 arquivos CSV (16 pares de braços) + KM_DIGITIZED_INDEX.csv.
Formato de cada CSV: linhas iniciadas por '#' = metadados (trial, source, panel, arm, reported_end, números em risco e seus tempos, eventos acumulados quando tabulados, notas);
depois cabeçalho e dados: time_<unit>, <surv_pct|cuminc_pct>, surv_prob. Cada linha é um ponto de degrau (início do platô); primeira linha = t0 (100 % ou 0 %); última linha = fim do seguimento com o valor final.

Método: máscara de cor por painel; calibração linear/piecewise pelos ticks (conferidos em recortes ampliados); rastreamento monotônico coluna a coluna
com exigência de contiguidade (glifos de texto ignorados); correção de metade da espessura da linha; colapso de descidas anti-aliased em um degrau único.
Validação: valor final digitalizado vs estimativa KM reportada (coluna reported_end): erro máximo 0,17 pp nas figuras de 600 dpi e da imagem docx do UID 22;
Fig S5 (coorte 350) conferida também aos 30 e 180 dias contra a tabela (≤0,3 pp). Tri.Fr eFig 6/7 sem valor tabulado (conferir visualmente e pelas contagens).

Unidades: TRISCEND II em meses (eixo do NEJM com ticks 0/1/6/12; mapeamento piecewise); TRILUMINATE em dias; Tri.Fr em meses.
Tipo de valor: TRISCEND II = incidência acumulada (%); demais = sobrevida livre de evento (%). A coluna surv_prob já está convertida (0-1) para o IPDfromKM.

Populações: TRISCEND II Fig 2 = mITT safety (259/133); TRILUMINATE UID 22/18 = coorte randomizada completa (285/287) e, nos painéis rotulados, 350 e 222;
Fig S5 = coorte primária 350 (175/175); Tri.Fr = ITT (152/147).

Limitações: UID 22 é imagem de baixa resolução (~6 px por 1 %); Tri.Fr é digitalização de scan (JPEG) com curva tracejada; TRISCEND II mapeamento de meses
não é linear em dias (visitas). Nenhum destes arquivos é fonte tier 1: são derivados (tier 3) e devem ser verificados contra Outcomes_TTE antes do uso.


## v02 (2026-08-17)
Correções após KM_DIGITIZATION_CHECK_v01: (1) toda curva começa em t=0 com 100 % (sobrevida) ou 0 % (incidência acumulada); eventos no dia 0 (ex.: S5 HFH device, 1 evento) ficam em t=0.001; (2) variações menores que max(0,12 pp; 0,4×100/n0) foram fundidas no degrau seguinte, eliminando a sobre-segmentação por anti-aliasing; o tempo do degrau é o do maior sub-degrau fundido; (3) valores finais inalterados (≤0,17 pp do reportado).

## v03 (2026-08-17)
Única mudança: TRILUMINATE_2y_TVsurgery_2y_572_Device.csv (evento dividido em t=9,39/9,70 d fundido; resíduo de 0,07 pp em t=730 absorvido no degrau de t=686,8 d) — 6 degraus = 6 cirurgias reportadas. Os outros 31 arquivos são byte-idênticos à v02.
