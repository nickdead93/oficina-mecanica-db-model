# 🔧 Modelagem e Lógica de Banco de Dados: ERP para Oficina Mecânica

Este repositório contém o projeto lógico, os scripts de criação (DDL), inserção de dados (DML) e consultas analíticas (DQL) para o gerenciamento de uma Oficina Mecânica, desenvolvido como desafio prático da Formação SQL da Digital Innovation One (DIO).

## 🎯 Objetivo de Negócio
O sistema foi desenhado para atuar como um mini-ERP, separando claramente o faturamento de **Mão de Obra** (Serviços) do consumo de **Estoque** (Peças), permitindo apuração de custos e rentabilidade (Visão FP&A) por Ordem de Serviço (OS).

## 🛠️ Tecnologias e Implementações
- **DDL:** Criação de tabelas com chaves primárias (PK), estrangeiras (FK) e restrições (`UNIQUE`, `NOT NULL`, `DEFAULT`).
- **DML:** Carga de dados simulada para "stress test" da arquitetura (Mock Data).
- **DQL:** Consultas estruturadas respondendo a perguntas de negócio com uso de:
  - Recuperações simples e filtros (`SELECT`, `WHERE`).
  - Junções complexas (`INNER JOIN`).
  - Agrupamentos e filtros de grupo (`GROUP BY`, `HAVING`).
  - Ordenação (`ORDER BY`).
  - **Atributos Derivados** (Cálculo em tempo de execução do Ticket Médio e Grand Total da OS).

## 📊 Arquitetura do Banco de Dados
Abaixo, o modelo relacional estruturado a partir da engenharia de dados:

![Diagrama da Oficina](Diagrama.drawio.png)
