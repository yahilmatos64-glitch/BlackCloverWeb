<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <div class="catalog-grid">
      <xsl:for-each select="grimorios/registro">
        <article class="grimoire-card">
          <div class="card-header">
            <span class="badge-id"><xsl:value-of select="@id"/></span>
            <span class="badge-clover">
              <xsl:value-of select="treboles"/> Hojas
            </span>
          </div>
          <xsl:if test="imagen != ''">
  <img class="card-img">
    <xsl:attribute name="src">
      <xsl:value-of select="imagen"/>
    </xsl:attribute>
    <xsl:attribute name="alt">
      <xsl:value-of select="nombre"/>
    </xsl:attribute>
  </img>
</xsl:if>
<xsl:if test="imagen != ''">
  <img class="card-img">
    <xsl:attribute name="src">
      <xsl:value-of select="imagen"/>
    </xsl:attribute>
    <xsl:attribute name="alt">
      <xsl:value-of select="nombre"/>
    </xsl:attribute>
  </img>
</xsl:if>
          <h3><xsl:value-of select="nombre"/></h3>
          <p class="portador"><strong>Portador:</strong> <xsl:value-of select="portador"/></p>
          <p class="orden"><strong>Orden:</strong> <xsl:value-of select="orden"/></p>
          <p class="atributo"><strong>Atributo:</strong> <xsl:value-of select="atributo"/></p>
          <p class="descripcion"><xsl:value-of select="descripcion"/></p>
          <div class="card-footer">
            <span class="rango"><xsl:value-of select="nivel"/></span>
          </div>
        </article>
      </xsl:for-each>
    </div>
  </xsl:template>
</xsl:stylesheet>