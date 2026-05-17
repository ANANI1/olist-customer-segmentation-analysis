# 🛍️ Customer Segmentation & Retention Analysis — Olist Dataset

## 📌 Présentation du projet

Ce projet analyse le comportement des clients à partir du dataset Olist afin d'identifier :

- les segments clients
- les clients à forte valeur
- la fidélisation
- la rétention client
- la valeur vie client (Customer Lifetime Value)

L'objectif est de produire des insights business permettant d'améliorer :

- la fidélisation
- les stratégies marketing
- la rétention
- la croissance des revenus

---

# 🛠️ Technologies utilisées

- PostgreSQL
- SQL
- pgAdmin
- Git
- GitHub

---

# 📂 Structure du projet

customer-segmentation-retention-analysis/

├── sql/

│ ├── 01_customer_segmentation.sql

│ ├── 02_rfm_analysis.sql

│ ├── 03_retention_analysis.sql

│ └── 04_customer_lifetime_value.sql

│

├── README.md

└── insights.md

---

# 🎯 Problématique métier

L'entreprise souhaite répondre aux questions suivantes :

- Quels sont les clients les plus importants ?
- Quels clients risquent de ne plus revenir ?
- Quel est le comportement d'achat des clients ?
- Quelle est la valeur moyenne générée par les clients ?
- Les clients restent-ils actifs au fil du temps ?

---

# 📊 Analyses réalisées

## 1. Customer Segmentation

Analyse des clients selon :

- nombre de commandes
- dépenses totales

Segments :

- VIP
- Loyal
- Regular

---

## 2. RFM Analysis

Mesures utilisées :

### Recency
Temps écoulé depuis le dernier achat

### Frequency
Nombre de commandes

### Monetary
Montant total dépensé

---

## 3. Retention Analysis

Analyse des cohortes :

- cohortes mensuelles
- activité client
- taux de rétention mensuel

---

## 4. Customer Lifetime Value (CLV)

Calcul :

CLV estimé :

CLV = Total dépensé par client

Mesures :

- total commandes
- dépenses totales
- panier moyen

---

# 📈 Principaux KPI

| KPI | Valeur |
|------|---------|
| Nombre total clients | ........ |
| Nombre clients VIP | .......... |
| Dépense moyenne client | ......... |
| Taux de rétention M1 | .......... |
| CLV moyen | ........... |

---

# 🧠 Compétences SQL utilisées

- JOIN
- GROUP BY
- CASE WHEN
- Aggregate Functions
- CTE
- Window Functions
- FIRST_VALUE()
- DATE_TRUNC()
- EXTRACT()
- Cohort Analysis
- Customer Segmentation

---

# 🚀 Compétences Data Analyst développées

- Analyse comportement client
- Analyse de rétention
- Segmentation marketing
- KPI business
- Analyse e-commerce
- Storytelling avec données

---

# 📚 Dataset

Dataset utilisé :

Olist Brazilian E-commerce Dataset

Source :

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
