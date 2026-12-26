<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:template match="/">
    <html>
      <head>
        <title>System Resource Report</title>
        <style>
          body { font-family: system-ui, -apple-system, sans-serif; margin: 2rem; color: #1f2937; }
          h2 { color: #111827; margin-top: 1.5rem; }
          table { border-collapse: collapse; width: 100%; max-width: 650px; margin-bottom: 1.5rem; }
          th, td { border: 1px solid #d1d5db; padding: 10px 14px; text-align: left; }
          th { background-color: #f3f4f6; font-weight: 600; }
          tr:nth-child(even) { background-color: #f9fafb; }
        </style>
      </head>
      <body>
        <h1>System Resource Diagnostics</h1>
        <h2>Extracted Raw Table</h2>
        <table>
          <tr>
            <th>Entry</th>
            <th>Info</th>
          </tr>
          <xsl:for-each select="SystemDiagnostics/RawDataTable/Rows/Row">
            <tr>
              <td><xsl:value-of select="Entry"/></td>
              <td><xsl:value-of select="Info"/></td>
            </tr>
          </xsl:for-each>
        </table>

        <h2>Calculated Resource Summary</h2>
        <table>
          <tr>
            <th>Resource</th>
            <th>Used</th>
            <th>Capacity</th>
            <th>Available</th>
            <th>Unit</th>
            <th>Utilization (%)</th>
          </tr>
          <xsl:for-each select="SystemDiagnostics/ResourceSummary/Resource">
            <tr>
              <td><xsl:value-of select="@type"/></td>
              <td><xsl:value-of select="Used"/></td>
              <td><xsl:value-of select="Capacity"/></td>
              <td><xsl:value-of select="Available"/></td>
              <td><xsl:value-of select="@unit"/></td>
              <td><xsl:value-of select="UtilizationPercent"/>%</td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
