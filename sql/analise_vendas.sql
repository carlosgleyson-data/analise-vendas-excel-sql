-- =====================================================
-- PROJETO: ANALISE DE VENDAS
-- FERRAMENTA: PostgreSQL
-- OBJETIVO: Analisar vendas, produtos, categorias e cidades.
-- AUTOR: Carlos Gleyson
-- =====================================================

-- 1. FATURAMENTO TOTAL, QUANTIDADE DE VENDAS,
-- UNIDADES VENDIDAS E TICKET MEDIO

SELECT
    COUNT(*) AS quantidade_vendas,
    SUM(quantidade) AS unidades_vendidas,
    SUM(valor_total) AS faturamento_total,
    AVG(valor_total) AS ticket_medio
FROM vendas;

-- 2. FATURAMENTO POR PRODUTO

SELECT
    produto,
    SUM(valor_total) AS faturamento
FROM vendas
GROUP BY produto
ORDER BY faturamento DESC;

-- 3. QUANTIDADE VENDIDA POR PRODUTO

SELECT
    produto,
    SUM(quantidade) AS unidades_vendidas
FROM vendas
GROUP BY produto
ORDER BY unidades_vendidas DESC;

-- 4. FATURAMENTO POR CIDADE

SELECT
    cidade,
    SUM(valor_total) AS faturamento
FROM vendas
GROUP BY cidade
ORDER BY faturamento DESC;

-- 5. QUANTIDADE DE VENDAS POR CIDADE

SELECT
    cidade,
    COUNT(*) AS quantidade_vendas
FROM vendas
GROUP BY cidade
ORDER BY quantidade_vendas DESC;

-- 6. FATURAMENTO POR CATEGORIA

SELECT
    categoria,
    SUM(valor_total) AS faturamento
FROM vendas
GROUP BY categoria
ORDER BY faturamento DESC;

-- 7. UNIDADES VENDIDAS POR CATEGORIA

SELECT
    categoria,
    SUM(quantidade) AS unidades_vendidas
FROM vendas
GROUP BY categoria
ORDER BY unidades_vendidas DESC;