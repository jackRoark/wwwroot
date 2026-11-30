<cfset skus = "44875,44876,44877,43771,42638,42639,42640,43993,44661,44153,44154,44155,44156,44157,4007415,4005138,4005153,45515,45517,4269262,4126587,4126595,45516,45518,43098,43099,43100,43101,43102,43103,44660,44417,44418,44419,44420,44421">

<cfset footSkus = "44875,44876,44877,43771,4005138,4005153,4007415,45515,45517,4269262">

<cfquery name="q_prices" datasource="#application.bhsOrderInfo1#">
    SELECT
        adj.vc_sku AS aceNumber,
        adj.sm_eachCost AS cost,
        adj.level2 AS retail,
        CASE WHEN adj.vc_sku IN (<cfqueryparam cfsqltype="cf_sql_varchar" value="#footSkus#" list="true">)
             THEN dbo.RoundUpToCustomEndings(adj.level2 / 5.0)
        END AS footPrice
    FROM (
        SELECT
            vc_sku,
            sm_eachCost,
            CASE
                WHEN vc_sku = '42638'  AND sm_level2 < 13.99 THEN 13.99
                WHEN vc_sku = '4005153'                      THEN 12.99
                ELSE sm_level2
            END AS level2
        FROM tb_detail4
    ) AS adj
    WHERE adj.vc_sku IN (<cfqueryparam cfsqltype="cf_sql_varchar" value="#skus#" list="true">)
</cfquery>

<cfset priceBySku = {}>
<cfloop query="q_prices">
    <cfset priceBySku[trim(aceNumber)] = { cost = cost, retail = retail, footPrice = footPrice }>
</cfloop>

<cfscript>
    function fmtCost(required string sku) {
        if (!structKeyExists(priceBySku, sku) || !isNumeric(priceBySku[sku].cost)) return "";
        return replace(numberFormat(priceBySku[sku].cost, "0.00"), ".", "X");
    }
    function fmtRetail(required string sku) {
        if (!structKeyExists(priceBySku, sku)) return "";
        var p = priceBySku[sku];
        if (listFind(footSkus, sku)) {
            if (!isNumeric(p.retail) || !isNumeric(p.footPrice)) return "";
            return numberFormat(p.footPrice, "0.00") & "/" & numberFormat(p.retail, "0.00");
        }
        if (!isNumeric(p.retail)) return "";
        return "$" & numberFormat(p.retail, "0.00");
    }
</cfscript>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>PVC Pipe - By the Length</title>
<CFINCLUDE template="/opa/wof2/menu.inc">
<style>
  :root{--bg:#f3f6f8;--card:#fff;--text:#1f2a33;--muted:#6b7a86;--accent:#2b6f8e;--head:#dcebf2;--line:#dde5ea;--stripe:#f8fafb}
  @media (prefers-color-scheme:dark){:root{--bg:#14191d;--card:#1c2329;--text:#e8eef2;--muted:#93a3ae;--accent:#6cb4d4;--head:#243541;--line:#2f3b44;--stripe:#202830}}
  *{box-sizing:border-box}
  body{margin:0;background:var(--bg);color:var(--text);font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;line-height:1.4}
  main{max-width:760px;margin:0 auto;padding:2px 4px 40px}
  h1{font-size:1.6rem;margin:0 0 4px}
  .sub{color:var(--muted);margin:0 0 4px;font-size:.9rem}
  section{background:var(--card);border:1px solid var(--line);border-radius:2px;margin-bottom:0px;overflow:hidden}
  h2{font-size:.80rem;margin:0;padding:2px 2px 2px 16px;border-top:2px solid var(--accent);letter-spacing:.02em}
  tr.sep td{border-top:2px solid var(--accent)}
  .scroll{overflow-x:auto}
  table{width:100%;border-collapse:collapse;font-size:.95rem}
  table{table-layout:fixed}
    th:nth-child(1),td:nth-child(1){width:105px}
    th:nth-child(2),td:nth-child(2){width:75px}
    th:nth-child(3),td:nth-child(3){width:175px}
    th:nth-child(4),td:nth-child(4){width:175px}
  th,td{padding:2px 20px;text-align:left;white-space:nowrap}
  th{background:var(--head);font-size:.78rem;text-transform:uppercase;letter-spacing:.05em}
  tbody tr:nth-child(even){background:var(--stripe)}
  td{border-top:1px solid var(--line)}
  .num{text-align:right;font-variant-numeric:tabular-nums}
  @media print{
    :root,:root:not([data-theme="light"]){--bg:#fff;--card:#fff;--text:#000;--muted:#444;--accent:#000;--head:#fff;--line:#999;--stripe:#fff}
    @page{margin:5mm 35mm;}
    html,body{background:#fff !important;color:#000 !important}
    main{max-width:none;padding:0}
    section{border:1px solid #999;border-radius:0;break-inside:avoid;margin-bottom:0px}
    h2{border-top:1px solid #000}
    th{border-bottom:1px solid #000}
    th,td{padding:1px 5px;font-size:10.5pt}
    tbody tr:nth-child(even){background:#fff}
    .scroll{overflow:visible}
  }
</style>
</head>
<body>
<main>
  <h1>PVC Pipe &ndash; by the LENGTH & FOOT</h1>
<section><h2>PVC, Sch 40, 10&#x27; (red lettering)<span style="float: right">&#8681; foot OR length &#8681;</span></h2><div class="scroll"><table><tbody>
<tr><td>44875</td><td>1/2 X 10</td><td class="num"><cfoutput>#fmtCost("44875")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44875")#</cfoutput></td></tr>
<tr><td>44876</td><td>3/4 X 10</td><td class="num"><cfoutput>#fmtCost("44876")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44876")#</cfoutput></td></tr>
<tr><td>44877</td><td>1 X 10</td><td class="num"><cfoutput>#fmtCost("44877")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44877")#</cfoutput></td></tr>
<tr><td>43771</td><td>1-1/4 X 10</td><td class="num"><cfoutput>#fmtCost("43771")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43771")#</cfoutput></td></tr>
<tr class="sep"><td>42638</td><td>1 1/2 X 10</td><td class="num"><cfoutput>#fmtCost("42638")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("42638")#</cfoutput></td></tr>
<tr><td>42639</td><td>2 X 10</td><td class="num"><cfoutput>#fmtCost("42639")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("42639")#</cfoutput></td></tr>
<tr><td>42640</td><td>3 X 10</td><td class="num"><cfoutput>#fmtCost("42640")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("42640")#</cfoutput></td></tr>
<tr><td>43993</td><td>4 X 10</td><td class="num"><cfoutput>#fmtCost("43993")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43993")#</cfoutput></td></tr>
</tbody></table></div></section>
<section><h2>PVC, Sch 40, 20&#x27; (red lettering)</h2><div class="scroll"><table><tbody>
<tr><td>44661</td><td>1/2 X 20</td><td class="num"><cfoutput>#fmtCost("44661")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44661")#</cfoutput></td></tr>
<tr><td>44153</td><td>3/4 X 20</td><td class="num"><cfoutput>#fmtCost("44153")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44153")#</cfoutput></td></tr>
<tr><td>44154</td><td>1 X 20</td><td class="num"><cfoutput>#fmtCost("44154")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44154")#</cfoutput></td></tr>
<tr><td>44155</td><td>1-1/4 X 20</td><td class="num"><cfoutput>#fmtCost("44155")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44155")#</cfoutput></td></tr>
<tr><td>44156</td><td>1-1/2 X 20</td><td class="num"><cfoutput>#fmtCost("44156")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44156")#</cfoutput></td></tr>
<tr><td>44157</td><td>2 X 20</td><td class="num"><cfoutput>#fmtCost("44157")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44157")#</cfoutput></td></tr>
<tr><td>4007415</td><td>2-1/2 X 20</td><td class="num"><cfoutput>#fmtCost("4007415")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4007415")#</cfoutput></td></tr>
</tbody></table></div></section>
<section><h2>PVC, DWV, 10&#x27; (cellcore, black lettering)<span style="float: right">&#8681; foot OR length &#8681;</span></h2><div class="scroll"><table><tbody>
<tr><td>4005138</td><td>1-1/2 X 10</td><td class="num"><cfoutput>#fmtCost("4005138")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4005138")#</cfoutput></td></tr>
<tr><td>4005153</td><td>2 X 10</td><td class="num"><cfoutput>#fmtCost("4005153")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4005153")#</cfoutput></td></tr>
<tr><td>45515</td><td>3 X 10</td><td class="num"><cfoutput>#fmtCost("45515")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("45515")#</cfoutput></td></tr>
<tr><td>45517</td><td>4 X 10</td><td class="num"><cfoutput>#fmtCost("45517")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("45517")#</cfoutput></td></tr>
<tr><td>4269262</td><td>6 x 10</td><td class="num"><cfoutput>#fmtCost("4269262")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4269262")#</cfoutput></td></tr>
</tbody></table></div></section>
<section><h2>PVC, DWV, 20&#x27; (cellcore, black lettering)</h2><div class="scroll"><table><tbody>
<tr><td>4126587</td><td>1-1/2 X 20</td><td class="num"><cfoutput>#fmtCost("4126587")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4126587")#</cfoutput></td></tr>
<tr><td>4126595</td><td>2 X 20</td><td class="num"><cfoutput>#fmtCost("4126595")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("4126595")#</cfoutput></td></tr>
<tr><td>45516</td><td>3 X 20</td><td class="num"><cfoutput>#fmtCost("45516")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("45516")#</cfoutput></td></tr>
<tr><td>45518</td><td>4 X 20</td><td class="num"><cfoutput>#fmtCost("45518")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("45518")#</cfoutput></td></tr>
</tbody></table></div></section>
<section><h2>PVC, Class 160-200, 10&#x27; (thin wall)</h2><div class="scroll"><table><tbody>
<tr><td>43098</td><td>1/2 x 10</td><td class="num"><cfoutput>#fmtCost("43098")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43098")#</cfoutput></td></tr>
<tr><td>43099</td><td>3/4 x 10</td><td class="num"><cfoutput>#fmtCost("43099")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43099")#</cfoutput></td></tr>
<tr><td>43100</td><td>1 x 10</td><td class="num"><cfoutput>#fmtCost("43100")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43100")#</cfoutput></td></tr>
<tr><td>43101</td><td>1 1/4 x 10</td><td class="num"><cfoutput>#fmtCost("43101")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43101")#</cfoutput></td></tr>
<tr><td>43102</td><td>1 1/2 x 10</td><td class="num"><cfoutput>#fmtCost("43102")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43102")#</cfoutput></td></tr>
<tr><td>43103</td><td>2 x 10</td><td class="num"><cfoutput>#fmtCost("43103")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("43103")#</cfoutput></td></tr>
</tbody></table></div></section>
<section><h2>PVC, Class 160-200, 20&#x27; (thin wall)</h2><div class="scroll"><table><tbody>
<tr><td>44660</td><td>1/2 x 20</td><td class="num"><cfoutput>#fmtCost("44660")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44660")#</cfoutput></td></tr>
<tr><td>44417</td><td>3/4 x 20</td><td class="num"><cfoutput>#fmtCost("44417")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44417")#</cfoutput></td></tr>
<tr><td>44418</td><td>1 x 20</td><td class="num"><cfoutput>#fmtCost("44418")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44418")#</cfoutput></td></tr>
<tr><td>44419</td><td>1-1/4 x 20</td><td class="num"><cfoutput>#fmtCost("44419")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44419")#</cfoutput></td></tr>
<tr><td>44420</td><td>1-1/2 x 20</td><td class="num"><cfoutput>#fmtCost("44420")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44420")#</cfoutput></td></tr>
<tr><td>44421</td><td>2 x 20</td><td class="num"><cfoutput>#fmtCost("44421")#</cfoutput></td><td class="num"><cfoutput>#fmtRetail("44421")#</cfoutput></td></tr>
</tbody></table></div></section>
</main>
</body>
</html>