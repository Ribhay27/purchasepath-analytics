# PurchasePath — GA4 E-commerce Product & Growth Analytics

## Overview

PurchasePath analyzes Google Analytics 4 e-commerce data in BigQuery to understand how users move from browsing products to completing a purchase.

The dataset contains roughly **4.3 million events across 270K+ users and 92 days**. The project moves from raw event data to session-level funnel analysis, segment comparison, statistical validation, business opportunity sizing, and an experiment recommendation.

The project focuses on one main question:

> **Which customer segment should the business prioritize to improve purchase conversion, and how large is the potential opportunity?**

## Analysis Workflow

1. Profile raw GA4 events and validate data quality
2. Flatten nested event fields into a clean event model
3. Aggregate event activity into one row per session
4. Build the product-view-to-purchase funnel
5. Compare conversion across device, channel, geography, and product segments
6. Test whether the strongest conversion gaps are statistically meaningful
7. Estimate the modeled revenue opportunity from improving conversion
8. Design an A/B test around the strongest finding
9. Present the final recommendation in Tableau and a stakeholder summary

## Current Progress

- **Data profiling:** complete
- **Purchase and revenue quality checks:** complete
- **Device, geography, and acquisition profiling:** complete
- **Clean event model:** in progress
- **Session model:** next
- **Funnel, segmentation, statistics, opportunity sizing, and dashboard:** upcoming

## Tools

- BigQuery
- SQL
- Python
- Tableau

## Supporting Analysis

Acquisition, product performance, new vs. returning users, and repeat purchasing will be included where they help explain the main conversion problem.
