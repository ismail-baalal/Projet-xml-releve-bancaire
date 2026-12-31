<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html>
        <head>
            <meta charset="UTF-8"/>
            <title>Relevé bancaire</title>

            <style>
                * {
                    box-sizing: border-box;
                }

                body {
                    font-family: Arial, sans-serif;
                    background: #f3f3ee;
                    margin: 0;
                    padding: 25px;
                    color: #343a35;
                }

                .container {
                    max-width: 1100px;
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
                    margin-bottom: 24px;
                }

                .account {
                    background: white;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                    padding: 17px;
                    margin-bottom: 18px;
                    line-height: 1.9;
                    font-size: 13px;
                }

                .account strong {
                    color: #405848;
                }

                .stats {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 12px;
                    margin-bottom: 20px;
                }

                .stat {
                    background: white;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                    padding: 15px;
                    text-align: center;
                }

                .label {
                    display: block;
                    color: #858a7e;
                    font-size: 11px;
                    margin-bottom: 7px;
                }

                .value {
                    font-size: 21px;
                    font-weight: bold;
                }

                .total-operations {
                    color: #405848;
                }

                .credit-value {
                    color: #426b47;
                }

                .debit-value {
                    color: #a05d3f;
                }

                .table-box {
                    background: white;
                    padding: 15px;
                    border: 1px solid #dfe2d8;
                    border-radius: 7px;
                }

                h2 {
                    color: #405848;
                    font-size: 16px;
                    margin: 3px 0 13px;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th {
                    background: #455449;
                    color: white;
                    padding: 13px 9px;
                    font-size: 12px;
                }

                td {
                    padding: 12px 9px;
                    text-align: center;
                    font-size: 12px;
                    border-bottom: 1px solid #e9eae4;
                }

                tr:nth-child(even) {
                    background: #f6f6f1;
                }

                .credit {
                    color: #426b47;
                    background: #e7f0e6;
                    padding: 5px 9px;
                    border-radius: 4px;
                    font-weight: bold;
                }

                .debit {
                    color: #a05d3f;
                    background: #f8e9df;
                    padding: 5px 9px;
                    border-radius: 4px;
                    font-weight: bold;
                }

                .amount {
                    font-weight: bold;
                }

                .footer {
                    text-align: center;
                    color: #858a7e;
                    margin-top: 18px;
                    font-size: 11px;
                }

                @media (max-width: 650px) {
                    body {
                        padding: 12px;
                    }

                    th, td {
                        padding: 9px 5px;
                        font-size: 10px;
                    }
                }
            </style>

        </head>

        <body>

            <div class="container">

                <h1>Relevé bancaire</h1>

                <p class="subtitle">
                    Historique des opérations du compte
                </p>

                <!-- Informations du compte -->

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

                <!-- Statistiques -->

                <div class="stats">

                    <div class="stat">
                        <span class="label">Nombre d'opérations</span>
                        <span class="value total-operations">
                            <xsl:value-of
                                select="count(releve/operations/operation)"/>
                        </span>
                    </div>

                    <div class="stat">
                        <span class="label">Total des crédits</span>
                        <span class="value credit-value">
                            <xsl:value-of
                                select="format-number(sum(releve/operations/operation[@type='CREDIT']/@montant), '#,##0.00')"/>
                        </span>
                    </div>

                    <div class="stat">
                        <span class="label">Total des débits</span>
                        <span class="value debit-value">
                            <xsl:value-of
                                select="format-number(sum(releve/operations/operation[@type='DEBIT']/@montant), '#,##0.00')"/>
                        </span>
                    </div>

                </div>

                <!-- Tableau des opérations -->

                <div class="table-box">

                    <h2>Détail des opérations bancaires</h2>

                    <table>

                        <tr>
                            <th>Date</th>
                            <th>Type</th>
                            <th>Description</th>
                            <th>Montant</th>
                        </tr>

                        <xsl:for-each
                            select="releve/operations/operation">

                            <tr>

                                <td>
                                    <xsl:value-of select="@date"/>
                                </td>

                                <td>
                                    <xsl:choose>

                                        <xsl:when test="@type='CREDIT'">
                                            <span class="credit">
                                                CRÉDIT
                                            </span>
                                        </xsl:when>

                                        <xsl:otherwise>
                                            <span class="debit">
                                                DÉBIT
                                            </span>
                                        </xsl:otherwise>

                                    </xsl:choose>
                                </td>

                                <td>
                                    <xsl:value-of select="@description"/>
                                </td>

                                <td class="amount">
                                    <xsl:value-of
                                        select="format-number(@montant, '#,##0.00')"/>
                                </td>

                            </tr>

                        </xsl:for-each>

                    </table>

                </div>

                <div class="footer">
                    Relevé bancaire – Synthèse des opérations du compte
                </div>

            </div>

        </body>
        </html>

    </xsl:template>

</xsl:stylesheet>
