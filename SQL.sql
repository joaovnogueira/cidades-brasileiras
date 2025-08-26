#Os estados (todas as colunas)
SELECT *
FROM estados

#As cidades (apenas nome da cidade e estado a que pertence).
SELECT cidade, estado
FROM cidades

#As cidades (apenas nome da cidade e estado a que pertence) do Paraná. 
SELECT cidade, estado
FROM cidades
WHERE estado = "PR"

#O nome da cidade cujo id é igual a '2814'.
SELECT cidade
FROM cidades
WHERE id = "2814"

#A cidade cuja área é igual a '435036'.
SELECT cidade
FROM cidades
WHERE area_km2 = "435036"

#Os estados, mas mude o nome da coluna "UF" para "Sigla". 
SELECT uf AS "Sigla"
FROM estados

#A UF do estado onde está a cidade quem tem o id igual a '5061'
SELECT estado
FROM cidades
WHERE id = '5061'

#As cidades onde a população nativa é maior que 1 milhão. 
SELECT populacao_nativa, cidade
FROM cidades
WHERE populacao_nativa > 1000000

#As cidades que possuem área verde maior que 1 milhão de hectares.
SELECT area_verde_hectares , cidade
FROM cidades
WHERE area_verde_hectares > 1000000

#A quantidade de cidades brasileiras. 
SELECT count(cidade)
FROM cidades

#As cidades que são capitais.
SELECT cidade
FROM cidades
WHERE estado = capital
 
#As cidades onde a população é maior do que 5 milhões de habitantes.
SELECT cidade
FROM cidades
WHERE (populacao_nativa + populacao_imigrante) > 5000000

#As cidades onde não há moradores (população total igual a zero)
SELECT cidade
FROM cidades
WHERE (populacao_nativa + populacao_imigrante) = 0

#A quantidade de cidades onde as residências rurais são superiores às urbanas.
SELECT cidade
FROM cidades
WHERE residencias_rurais > residencias_urbanas

#O PIB total de Curitiba (4 PIB's + Impostos). 
SELECT PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos + Impostos
FROM cidades
WHERE cidade = 'Curitiba'

#O PIB per capita de Curitiba (PIB Total dividido pela população economicamente ativa).
SELECT (PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos + Impostos) / Populacao_Economicamente_Ativa
FROM cidades
WHERE cidade = 'Curitiba'

#As cidades onde o PIB total é inferior as despesas municipais.
SELECT cidade
FROM cidades
WHERE (PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos +  Impostos) < despesas_municipais

#A lista de tipos de urbanização 
SELECT DISTINCT rural_urbana
FROM cidades

#Cidades com IDH igual ou maior que 0.85 
SELECT cidade
FROM cidades
WHERE IDHM >= 0.85

#As cidades onde há mais bebês (menores que 1 ano) do que idosos (60 anos ou mais). 
SELECT estado, cidade
FROM cidades
WHERE pop_1 > pop_60_mais

#As cidades que estão no nível do mar.
SELECT cidade
FROM cidades
WHERE altitude = 0

#As cidades do Paraná em ordem alfabética.
SELECT cidade
FROM cidades
ORDER BY cidade ASC

#A quantidade de cidades por estado. 
SELECT count(cidade), estado
FROM cidades
GROUP BY estado

#A quantidade de cidades por estado ordenadas do maior para o menor.
SELECT count(cidade), estado
FROM cidades
GROUP BY estado
ORDER BY count(cidade)ASC

#O IDH médio do Brasil.
SELECT AVG(IDHM)
FROM cidades

#O IDH médio do Paraná. 
SELECT AVG(IDHM)
FROM cidades
WHERE estado = 'PR'

#As cidades que tem IDH maior que o IDH médio do Brasil. 
SELECT cidade
FROM cidades
WHERE IDHM > (SELECT AVG(IDHM) FROM cidades)

#As cidades que possuem o maior IDH de longevidade. 
SELECT cidade
FROM cidades
WHERE IDHM_Longevidade > (SELECT AVG(IDHM_Longevidade) FROM cidades)

#Os nomes das cidades que são do estado 'PR' 
SELECT cidade
FROM cidades
WHERE estado = 'PR'

#Os nomes das cidades que são do estado do Paraná. 
SELECT c.cidade AS Cidade , e.estado AS Estado
FROM cidades c
JOIN estados e
WHERE e.estado = 'Paraná' and
c.estado = 'PR'
ORDER BY c.cidade

#O PIB total do estado de São Paulo 
SELECT DISTINCT estado, PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos + Impostos
FROM cidades
WHERE estado = 'SP'
GROUP BY estado

#O PIB total de todos os estados, ordenados do maior para o menor.
SELECT DISTINCT estado, PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos + Impostos
FROM cidades
GROUP BY estado
ORDER BY PIB_Agropecuaria + PIB_Industria + PIB_Servicos + PIB_Servicos_Publicos + Impostos DESC

#A quantidade de cidades por estado onde a UBER atua, ordenada do maior pro menor.
SELECT estado, count(*)
FROM cidades
WHERE uber = 1
GROUP BY estado
ORDER BY count(*) DESC

#As 10 cidades com a maior quantidade de camas de hotel. 
SELECT cidade, hoteis_camas
FROM cidades
GROUP BY hoteis_camas 
ORDER BY hoteis_camas DESC LIMIT 10

#A cidade com a maior quantidade de tratores dentre as cidades com urbanização "Urbana" 
SELECT cidade, tratores
FROM cidades
WHERE residencias_urbanas > residencias_rurais
GROUP BY tratores
ORDER BY tratores DESC LIMIT 1

#A quantidade de carros e motos por pessoa no Brasil. 
SELECT (populacao_imigrante + populacao_nativa) / ((sum(motos)) + (sum(carros)))
FROM cidades

#As cidades onde existe apenas 1 casa para cada 10 ou mais pessoas.
SELECT cidade
FROM cidades
WHERE ((populacao_imigrante + populacao_nativa) / (residencias_urbanas + residencias_rurais)) > 10 

#Os estados nos quais não há McDonald's. 
SELECT * FROM (select estado, SUM(McDonalds) as quantidade from cidades_brasileiras.cidades GROUP BY estado) as resultado
WHERE resultado.quantidade = 0;

#alternativa de descobrir a capital de cada estado
SELECT id, cidade, capital, uf
FROM cidades
RIGHT JOIN estados ON
capital = uf


