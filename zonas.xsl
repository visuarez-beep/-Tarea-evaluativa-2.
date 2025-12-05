<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" />

    <xsl:template match="//zonas">

        <html lang="es">
            <head>
                <link href="./css/estilo.css" rel="stylesheet" type="text/css" />
                <meta charset="utf-8"/>
                <meta name="description" content="Página principal" />
                <title>titulo de la web</title>
            </head>
            

            <body>
                <header>
                    <img src= "./img/logotipo.png" alt= "Reservas" />
                    <a href="zonas.xml">Zonas</a>
                    <a href="plantas.xml">Plantas</a>
                    <a href="actividades.xml">Actividades</a>
                </header>
                
                <main>
                    <table>
                        <tr>
                            <th>ZONA</th>
                            <th>Ubicacion</th>
                            <th>Horario</th>
                        </tr>
                        <xsl:apply-templates select="zona[number(substring-before(horarioapertura, ':')) &lt;=10]"/>
                    </table>
                </main>

                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>
    <xsl:template match="zona">
        <tr>
            <td><xsl:value-of select="nombre"/></td>
            <xsl:choose>
                <xsl:when test="contains(ubicacion,'Exterior')">
                        <td class="azul"><xsl:value-of select="ubicacion"/></td>
                </xsl:when>
                <xsl:otherwise>
                    <td><xsl:value-of select="ubicacion"/></td>
                </xsl:otherwise>
            </xsl:choose>
            
            
            <td><xsl:value-of select="horarioapertura"/>-<xsl:value-of select="horariocierre"/></td>
        </tr>
    </xsl:template>
</xsl:stylesheet>
