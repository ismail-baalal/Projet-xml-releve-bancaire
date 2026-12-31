<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Opérations de crédit</title>
                
                <style>
                    * {
                    box-sizing: border-box;
                    }
                    
                    body {
                    font-family: Arial, sans-serif;
                    background: #f3f3ee;
                    margin: 0;
                    padding: 30px;
                    color: #343a35;
                    }
                    
                    .container {
                    max-width: 950px;
                    margin: auto;
                    }
                    
                    h1 {
                    text-align: center;
                    color: #35483d;
                    font-size: 27px;
                    margin-bottom: 7px;
                    }
                    
                    .subtitle {
                    text-align: center;
                    color: #858a7e;
                    font-size: 13px;
                    margin-bottom: 25px;
                    }
                    
                    .account {
                    background: white;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                    padding: 18px;
                    margin-bottom: 20px;
                    line-height: 2;
                    font-size: 13px;
                    }
                    
                    .account strong {
                    color: #405848;
                    }
                    
                    .summary {
                    display: grid;
                    grid-template-columns: repeat(2, 1fr);
                    gap: 14px;
                    margin-bottom: 20px;
                    }
                    
                    .stat {
                    background: white;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                    padding: 18px;
                    text-align: center;
                    }
                    
                    .label {
                    display: block;
                    color: #858a7e;
                    font-size: 12px;
                    margin-bottom: 9px;
                    }
                    
                    .value {
                    font-size: 24px;
                    font-weight: bold;
                    color: #426b47;
                    }
                    
                    .table-box {
                    background: white;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                    padding: 18px;
                    }
                    
                    h2 {
                    color: #405848;
                    font-size: 16px;
                    margin: 3px 0 16px;
                    }
                    
                    table {
                    width: 100%;
                    border-collapse: collapse;
                    }
                    
                    th {
                    background: #455449;
                    color: white;
                    padding: 14px 10px;
                    font-size: 12px;
                    }
                    
                    td {
                    padding: 14px 10px;
                    text-align: center;
                    font-size: 13px;
                    border-bottom: 1px solid #e9eae4;
                    }
                    
                    tr:nth-child(even) {
                    background: #f6f6f1;
                    }
                    
                    .credit {
                    color: #426b47;
                    background: #e7f0e6;
                    padding: 6px 11px;
                    border-radius: 4px;
                    font-weight: bold;
                    }
                    
                    .amount {
                    color: #426b47;
                    font-weight: bold;
                    }
                    
                    .footer {
                    text-align: center;
                    color: #858a7e;
                    margin-top: 22px;
                    padding-top: 14px;
                    border-top: 1px solid #dfe2d8;
                    font-size: 11px;
                    }
                    
                </style>
                
            </head>
            
            <body>
                
                <div class="container">
                    
                    <h1>Opérations de crédit</h1>
                    
                    <p class="subtitle">
                        Historique des montants crédités sur le compte bancaire
                    </p>
                    
                    <div class="account">
                        
                        <strong>RIB :</strong>
                        <xsl:value-of select="releve/@RIB"/>
                        
                        <br/>
                        
                        <strong>Date du relevé :</strong>
                        <xsl:value-of select="releve/dateReleve"/>
                        
                        <br/>
                        
                        <strong>Période :</strong>
                        Du
                        <xsl:value-of select="releve/operations/@dateDebut"/>
                        au
                        <xsl:value-of select="releve/operations/@dateFin"/>
                        
                        <br/>
                        
                        <strong>Solde du compte :</strong>
                        <xsl:value-of select="format-number(releve/solde, '#,##0.00')"/>
                        
                    </div>
                    
                    <div class="summary">
                        
                        <div class="stat">
                            
                            <span class="label">
                                Nombre d'opérations de crédit
                            </span>
                            
                            <span class="value">
                                <xsl:value-of select="count(releve/operations/operation[@type='CREDIT'])"/>
                            </span>
                            
                        </div>
                        
                        <div class="stat">
                            
                            <span class="label">
                                Total des crédits
                            </span>
                            
                            <span class="value">
                                <xsl:value-of select="format-number(sum(releve/operations/operation[@type='CREDIT']/@montant), '#,##0.00')"/>
                            </span>
                            
                        </div>
                        
                    </div>
                    
                    <div class="table-box">
                        
                        <h2>Historique des opérations de crédit</h2>
                        
                        <table>
                            
                            <tr>
                                <th>Date</th>
                                <th>Type</th>
                                <th>Description</th>
                                <th>Montant</th>
                            </tr>
                            
                            <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                                
                                <tr>
                                    
                                    <td>
                                        <xsl:value-of select="@date"/>
                                    </td>
                                    
                                    <td>
                                        <span class="credit">
                                            CRÉDIT
                                        </span>
                                    </td>
                                    
                                    <td>
                                        <xsl:value-of select="@description"/>
                                    </td>
                                    
                                    <td class="amount">
                                        <xsl:value-of select="format-number(@montant, '#,##0.00')"/>
                                    </td>
                                    
                                </tr>
                                
                            </xsl:for-each>
                            
                        </table>
                        
                    </div>
                    
                    <div class="footer">
                        Relevé bancaire – Historique des crédits
                    </div>
                    
                </div>
                
            </body>
        </html>
        
    </xsl:template>
    
</xsl:stylesheet>
