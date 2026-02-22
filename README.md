# QuickBite Express Crisis Recovery Analysis  

![Status](https://img.shields.io/badge/Project-Completed-brightgreen)
![Domain](https://img.shields.io/badge/Domain-Food%20Tech%20Analytics-blue)
![Focus](https://img.shields.io/badge/Focus-Crisis%20Recovery-red)
![Dataset](https://img.shields.io/badge/Dataset-Transactional%20Database-orange)
![Dashboard](https://img.shields.io/badge/Dashboard-Power%20BI-purple)
![SQL](https://img.shields.io/badge/Tool-SQL-4479A1)
![PowerBI](https://img.shields.io/badge/Tool-Power%20BI-F2C811)
![Excel](https://img.shields.io/badge/Tool-Excel-217346)

---

## 📑 Table of Contents
1. [Project Background](#1-project-background)  
2. [Data Set Overview](#2-data-set-overview)  
3. [Executive Summary](#3-executive-summary)  
4. [Key Insights](#4-key-insights)  
5. [Recommendations and Impact](#5-recommendations-and-impact)  
6. [Tools](#6-tools)  
7. [Author](#7-author)  
8. [Project Highlights](#project-highlights)  
9. [How to Use](#how-to-use)  
10. [Contact](#contact)

---

## 1. Project Background
QuickBite Express is a Bengaluru-based food-tech startup that faced a **severe business disruption in mid-2025** following a viral food safety scandal and prolonged delivery outages caused by monsoon conditions.

The incident coincided with aggressive competitor positioning, leading to a rapid erosion of customer trust and mass disengagement across key city hubs. Leadership required a **data-driven assessment** to understand the true scale of the crisis, distinguish perception from operational failure, and design a focused recovery strategy.

This project evaluates platform performance across two distinct phases:
- **Pre-Crisis Period:** January–May  
- **Crisis Period:** June–September  

The objective is to diagnose operational breakdowns, quantify revenue and engagement loss, analyze sentiment shifts, and provide actionable insights to guide recovery decisions.

---

## 2. Data Set Overview
The analysis is built on a structured relational dataset from the **QuickBite Express transactional database**, capturing the complete food delivery lifecycle from order placement to delivery and customer feedback.

The data follows a **star schema**, combining fact tables for transactional and performance metrics with dimension tables that provide business context.

The dataset enables analysis across:
- Customer ordering behavior  
- Restaurant and cuisine performance  
- Delivery efficiency and SLA compliance  
- Revenue, discounts, and cancellations  
- Customer ratings and sentiment  

### Fact Tables
- **fact_orders** — order-level transactions, pricing, discounts, payment method, cancellations  
- **fact_order_items** — item-level details, quantities, and pricing  
- **fact_ratings** — customer ratings, reviews, and sentiment scores  
- **fact_delivery_performance** — actual vs expected delivery time and distance  

### Dimension Tables
- **dim_customer** — signup date, city, acquisition channel  
- **dim_restaurant** — cuisine type, prep time, partnership model, activity status  
- **dim_delivery_partner** — vehicle type, employment status, average ratings  
- **dim_menu_item** — item category, vegetarian indicator, pricing  

#### Data Model overview

<img width="890" height="346" alt="data_modeal" src="https://github.com/user-attachments/assets/5471e25c-d400-4587-a8f7-dd88b2108399" />


---

## 3. Executive Summary
The analysis reveals that the crisis caused a **systemic operational failure rather than a gradual demand decline**.

Monthly order volume collapsed from **91,139 to 17,512**, representing an **80.8% reduction** within a single quarter. Despite this sharp drop, the technical churn rate remained relatively stable at approximately **7%**, indicating that customers did not permanently leave the platform but disengaged due to service failure and trust erosion.

Operational performance deteriorated significantly during the crisis period. **SLA breaches surged to nearly 88%**, driven primarily by delivery delays in Tier-1 cities such as **Ahmedabad and Bengaluru**. These failures directly impacted high-volume cuisine categories, particularly **North Indian and South Indian**, resulting in substantial revenue losses.

Customer sentiment analysis confirms that dissatisfaction was centered around **food quality, temperature, and delivery reliability**, rather than pricing or availability. Most critically, even **high-value loyal customers with historically strong ratings (4.5+) stopped ordering**, signaling a deep trust breakdown.

The findings indicate that recovery depends less on aggressive discounting and more on **restoring operational reliability, safety credibility, and targeted customer reactivation**.

### Dasboard Overview

<img width="618" height="349" alt="linkedln_project_section" src="https://github.com/user-attachments/assets/7096aae3-a237-438f-9da3-c44da03c9fea" />


---

## 4. Key Insights
- Total order volume declined by over **73,000 orders** immediately following the June incident  
- **87.84% SLA breach rate**, with Ahmedabad and Bengaluru showing the worst delivery performance  
- Major revenue erosion observed in:
  - North Indian cuisine: **7.43M**
  - South Indian cuisine: **5.69M**
- Customer reviews shifted toward strong negative keywords such as *Cold*, *Terrible*, and *Food Quality*  
- Traditional restaurants retained higher revenue (**1.9M**) compared to cloud kitchens (**0.82M**)  
- Previously loyal, high-value customers disengaged despite strong historical satisfaction  

---

## 5. Recommendations and Impact
- **Safety Transparency** — display live hygiene indicators and third-party safety certifications within the app  
  **Impact:** Rebuilds trust and directly addresses food safety concerns.

- **Logistics Overhaul** — prioritize delivery infrastructure improvements in Ahmedabad and Bengaluru  
  **Impact:** Reduces SLA breaches and restores delivery reliability.

- **Targeted Reactivation** — launch win-back campaigns focused on the top 5% of previous high-spending customers  
  **Impact:** Maximizes recovery ROI by focusing on customers with proven lifetime value.

- **Service Guarantee** — introduce an *On-Time or Free* delivery policy post-monsoon  
  **Impact:** Reinforces accountability and rebuilds confidence in service commitments.

---

## 6. Tools
- **SQL** — data extraction, segmentation, and complex aggregations  
- **Power BI** — trend analysis, SLA monitoring, and sentiment visualization  
- **Excel** — data cleaning, validation, and metric calculations  

---

## 7. Author
**Ghulam Mustafa** — Google Certified Data Analyst  

---

## Project Highlights
✔ Clear separation of operational vs demand-side failure  
✔ City-level and cuisine-level crisis diagnosis  
✔ Loyalty erosion identified among high-value users  
✔ Actionable recovery strategy backed by data  

---

## How to Use
- Clone or download the repository  
- Review the executive report  
- Open Power BI dashboards  
- Analyze trends across cities, cuisines, SLA, and sentiment  
- Apply insights to guide recovery decisions  

---

## 📞 Contacts & Links
- **Name:** Ghulam Mustafa  
- **Email:** ghulammustafa.ds.ai@gmail.com  
- **LinkedIn:** https://www.linkedin.com/in/ghulam-mustafa-data-analyst  
- **Video Overview :** https://youtu.be/x_ls17m7KBY
- **Portfolio Website:** https://mustafads.me/
- **Project Case STudy :** https://hot-girdle-a16.notion.site/Quick-Bite-Crisis-Recovery-Analysis-2e27b9ad8e33800fa31cdd565b8809ef
- 
