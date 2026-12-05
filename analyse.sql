-- A. Gennemsnitlig timepris pr. dansk kalendermåned og prisområde
SELECT
    strftime('%Y-%m', HourDK) AS maaned,
    PriceArea,
    ROUND(AVG(SpotPriceDKK), 2) AS gennemsnitspris
FROM elspotpriser
GROUP BY maaned, PriceArea
ORDER BY maaned, PriceArea;

-- B. Timer med negativ spotpris og observerede timer pr. dansk kalenderår og prisområde
SELECT
    strftime('%Y', HourDK) AS aar,
    PriceArea,
    SUM(CASE WHEN SpotPriceDKK < 0 THEN 1 ELSE 0 END) AS negative_timer,
    COUNT(*) AS timer_i_alt
FROM elspotpriser
GROUP BY aar, PriceArea
ORDER BY aar, PriceArea;

-- C. Laveste pris, højeste pris og spænd pr. dansk kalenderdag og prisområde
SELECT
    date(HourDK) AS dato,
    PriceArea,
    ROUND(MIN(SpotPriceDKK), 2) AS laveste,
    ROUND(MAX(SpotPriceDKK), 2) AS hoejeste,
    ROUND(MAX(SpotPriceDKK) - MIN(SpotPriceDKK), 2) AS spaend
FROM elspotpriser
GROUP BY dato, PriceArea
ORDER BY dato, PriceArea;

-- D. Absolut områdeforskel over 100 DKK/MWh
WITH par AS (
    SELECT b.SpotPriceDKK - a.SpotPriceDKK AS d
    FROM elspotpriser a
    JOIN elspotpriser b USING (HourUTC)
    WHERE a.PriceArea = 'DK1' AND b.PriceArea = 'DK2'
)
SELECT
    COUNT(*) AS matchede_timer,
    SUM(ABS(d) > 100) AS timer_over_100,
    AVG(ABS(d) > 100) AS andel_over_100
FROM par;

-- D2. Retning efter dansk kalenderår. Sammenlign før afrunding.
WITH par AS (
    SELECT strftime('%Y', a.HourDK) AS aar,
           b.SpotPriceDKK - a.SpotPriceDKK AS d
    FROM elspotpriser a
    JOIN elspotpriser b USING (HourUTC)
    WHERE a.PriceArea = 'DK1' AND b.PriceArea = 'DK2'
)
SELECT aar, COUNT(*) AS timer,
       SUM(d < 0) AS dk1_dyrest, ROUND(100.0 * AVG(d < 0), 2) AS dk1_pct,
       SUM(d > 0) AS dk2_dyrest, ROUND(100.0 * AVG(d > 0), 2) AS dk2_pct,
       SUM(d = 0) AS ens, ROUND(100.0 * AVG(d = 0), 2) AS ens_pct
FROM par
GROUP BY aar
ORDER BY aar;
