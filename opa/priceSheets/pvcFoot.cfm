<cfset skus = "44875,44876,44877,43771,4005138,4005153,4007415,45515,45517,4269262">

<!--- using bhsOrderInfo1 instead of bhsInventory1 because RoundUpToCustomEndings exist only in bhsOrderInfo1 --->
<cfquery name="q_prices" datasource="#application.bhsOrderInfo1#">
    SELECT
        vc_sku AS aceNumber,
        sm_level2 AS retail,
        dbo.RoundUpToCustomEndings(sm_level2 / 5.0) AS footPrice
    FROM tb_detail4
    WHERE vc_sku IN (<cfqueryparam cfsqltype="cf_sql_varchar" value="#skus#" list="true">)
</cfquery>

<cfset priceBySku = {}>
<cfloop query="q_prices">
    <cfset priceBySku[trim(aceNumber)] = { retail = retail, footPrice = footPrice }>
</cfloop>

<cfscript>
    function fmtRetail(required string sku) {
        if (!structKeyExists(priceBySku, sku)) return "";
        var p = priceBySku[sku];
        if (!isNumeric(p.retail) || !isNumeric(p.footPrice)) return "";
        return numberFormat(p.footPrice, "0.00") & "/" & numberFormat(p.retail, "0.00");
    }
</cfscript>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>PVC Pipe - By the Foot</title>
<CFINCLUDE template="/opa/wof2/menu.inc">
<style>
  :root{--bg:#f6f4ef;--card:#fff;--text:#2e2a24;--muted:#7a7165;--accent:#7d5a2e;--head:#ece2d2;--line:#e4dccd;--stripe:#faf8f4}
  @media (prefers-color-scheme:dark){:root{--bg:#171512;--card:#221e19;--text:#f0ebe2;--muted:#a39a8b;--accent:#d2a66a;--head:#3a3128;--line:#4a4036;--stripe:#2a241e}}
  *{box-sizing:border-box}
  body{margin:0;background:var(--bg);color:var(--text);font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;line-height:1.4}
  main{max-width:760px;margin:0 auto;padding:24px 16px 40px}
  h1{font-size:1.6rem;margin:0 0 4px}
  .sub{color:var(--muted);margin:0 0 24px;font-size:.9rem}
  section{background:var(--card);border:1px solid var(--line);border-radius:10px;margin-bottom:20px;overflow:hidden}
  h2{font-size:1rem;margin:0;padding:12px 16px;border-bottom:3px solid var(--accent);letter-spacing:.02em}
  .scroll{overflow-x:auto}
  table{width:100%;border-collapse:collapse;font-size:.95rem}
  th,td{padding:9px 16px;text-align:left;white-space:nowrap}
  th{background:var(--head);font-size:.78rem;text-transform:uppercase;letter-spacing:.05em}
  tbody tr:nth-child(even){background:var(--stripe)}
  td{border-top:1px solid var(--line)}
  .num{text-align:right;font-variant-numeric:tabular-nums}
  @media print{
    :root,:root:not([data-theme="light"]){--bg:#fff;--card:#fff;--text:#000;--muted:#444;--accent:#000;--head:#fff;--line:#999;--stripe:#fff}
    @page{margin:14mm}
    html,body{background:#fff !important;color:#000 !important}
    main{max-width:none;padding:0}
    section{border:1px solid #999;border-radius:0;break-inside:avoid;margin-bottom:12px}
    h2{border-bottom:2px solid #000}
    th{border-bottom:1px solid #000}
    th,td{padding:4px 12px;font-size:10.5pt}
    tbody tr:nth-child(even){background:#fff}
    .scroll{overflow:visible}
  }
</style>
</head>
<body>
<main>
  <h1>PVC Pipe &ndash; By the Foot</h1>
  <p class="sub">Retail shown as price per foot / price per length</p>
<section><h2>PVC, Sch 40, 10&#x27; (red lettering)</h2><div class="scroll"><table><thead><tr><th>Ace #</th><th>Size</th><th class="num">Retail</th></tr></thead><tbody>
<cfoutput><tr><td>44875</td><td>1/2 X 10</td><td class="num">#fmtRetail("44875")#</td></tr>
<tr><td>44876</td><td>3/4 X 10</td><td class="num">#fmtRetail("44876")#</td></tr>
<tr><td>44877</td><td>1 X 10</td><td class="num">#fmtRetail("44877")#</td></tr>
<tr><td>43771</td><td>1-1/4 X 10</td><td class="num">#fmtRetail("43771")#</td></tr></cfoutput>
</tbody></table></div></section>
<section><h2>PVC, DWV, 10&#x27; (cellcore, black lettering)</h2><div class="scroll"><table><thead><tr><th>Ace #</th><th>Size</th><th class="num">Retail</th></tr></thead><tbody>
<cfoutput><tr><td>4005138</td><td>1-1/2 X 10</td><td class="num">#fmtRetail("4005138")#</td></tr>
<tr><td>4005153</td><td>2 X 10</td><td class="num">#fmtRetail("4005153")#</td></tr>
<tr><td>4007415</td><td>2-1/2 x 10</td><td class="num">#fmtRetail("4007415")#</td></tr>
<tr><td>45515</td><td>3 X 10</td><td class="num">#fmtRetail("45515")#</td></tr>
<tr><td>45517</td><td>4 X 10</td><td class="num">#fmtRetail("45517")#</td></tr>
<tr><td>4269262</td><td>6 x 10</td><td class="num">#fmtRetail("4269262")#</td></tr></cfoutput>
</tbody></table></div></section>
</main>
</body>
</html>