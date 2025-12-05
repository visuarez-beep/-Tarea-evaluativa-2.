<?xml version="1.0" encoding="UTF-8"?>  
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" />

    <xsl:template match="/">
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
                    <h1>Actividades del mes 11</h1>
                    <xsl:variable name="mes" select="//actividad[substring(fechaHora,6,2)='11']"/>
                    <xsl:apply-templates select="$mes">
                        <xsl:sort select="fechaHora" data-type="date" order="descending"/>
                    </xsl:apply-templates>
                </main>

                <footer>
                    <address>&#169; Desarrollado por info@birt.eus</address>
                </footer>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="actividad">
       <article class="actividades">
				<h4><xsl:value-of select="titulo"/>- <xsl:value-of select="count(./responsables/responsable)"/> Responsables</h4>
				<h2>Fecha: <xsl:value-of select="substring(fechaHora, 1, 10)"/> </h2>
				<h2>Hora: <xsl:value-of select="substring(fechaHora, 12, 5)"/></h2>
				<h2>Lugar: <xsl:value-of select="@sala"/></h2>
				<ul>
					<xsl:apply-templates select="responsables/responsable"/>
				</ul>
			</article>
    </xsl:template>

    <xsl:template match="responsable">
        <li><xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/></li>
        </xsl:template>
</xsl:stylesheet>