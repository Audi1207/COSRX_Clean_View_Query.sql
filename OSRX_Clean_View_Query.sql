USE [COSRX_PRODUCTS]
GO

/****** Object:  View [dbo].[VW_COSRX_CLEAN_PRODUCTS]    Script Date: 11/22/2025 2:05:35 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[VW_COSRX_CLEAN_PRODUCTS] AS
SELECT
    product_name,
    LEFT(active_date, 10) AS Clean_Active_Date,
    TRY_CAST(REPLACE(REPLACE(price_range, 'Rp', ''), '.', '') AS DECIMAL(10, 0)) AS Numeric_Price,
    average_rating,
    total_reviews,
    default_category,
    brand_name,
    product_id,
    beauty_point_earned,
    url,
    active_date AS Original_Active_Date, 
    price_range AS Original_Price_Range, 
    price_by_combinations,
    categories,
    rating_types_str,
    average_rating_by_types,
    total_recommended_count,
    total_repurchase_maybe_count,
    total_repurchase_no_count,
    total_repurchase_yes_count,
    total_in_wishlist
FROM
    dbo.COSRX_RAW;
GO


