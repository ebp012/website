<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/page">
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><xsl:value-of select="title"/> - esha's website</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css"  type='text/css'/>
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <link href='../styles/sigma.css' rel='stylesheet' type='text/css' />
    <link href='../indexstyle.css' rel='stylesheet' type='text/css'/>
    <style>
        #bgcontainer {
        background: url(https://t3.ftcdn.net/jpg/01/05/54/98/360_F_105549841_qGAF80yXJ0pfwV1RsxMCLXaJ8ae2rlRY.jpg);
        }
        strong {font-family: Georgia, 'Times New Roman', Times, serif !important; font-weight: bold !important;}
    </style>
</head>
<body onload='document.getElementById("main-container").classList.add("container");langChanger();'>
    <div id="bgcontainer"></div>
    <svg style="position: absolute; width: 0; height: 0;" xmlns="http://www.w3.org/2000/svg">
        <defs>
        <filter id="crystal-distortion">
            <feTurbulence baseFrequency="0.008" numOctaves="2" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="9"/>
        </filter>
        <filter id="crystal-distortion-hover">
            <feTurbulence baseFrequency="0.008" numOctaves="2" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="16"/>
            <feColorMatrix type="saturate" values="1.025"/>
            <feColorMatrix type="hueRotate" values="12"/>
        </filter>
        <filter id="crystal-distortion-hover-button">
            <feTurbulence baseFrequency="0.008" numOctaves="2" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="24"/>
            <feColorMatrix type="saturate" values="1.05"/>
            <feColorMatrix type="hueRotate" values="12"/>
        </filter>
        <filter id="crystal-distortion-plus">
            <feTurbulence baseFrequency="0.008" numOctaves="2" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="72"/>
            <feColorMatrix type="saturate" values="1.05"/>
        </filter>
        <filter id="crystal-distortion-plus-two">
            <feTurbulence baseFrequency="0.016" numOctaves="6" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="96"/>
            <feColorMatrix type="saturate" values="0.85"/>
        </filter>
        <filter id="crystal-distortion-plus-three">
            <feTurbulence baseFrequency="0.016" numOctaves="6" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="144"/>
            <feColorMatrix type="saturate" values="0.85"/>
        </filter>
        <filter id="crystal-distortion-minus">
            <feTurbulence baseFrequency="0.008" numOctaves="2" result="turbulence"/>
            <feDisplacementMap in="SourceGraphic" in2="turbulence" scale="24"/>
            <feColorMatrix type="saturate" values="1.05"/>
        </filter>
        </defs>
    </svg>
    <xsl:if test="@type='article'">
        <style>.desk-paper p {text-indent: 32pt;} .desk-paper p:after{content:'';height:10pt;}</style>
    </xsl:if>
    <script src='../homepage-translation.js'></script>
    <div id='main-container'>
        <xsl:attribute name="class">
            cs-<xsl:value-of select="@colour"/>
        </xsl:attribute>
        <!-- Contents' Section -->
        <div id="main" class="content-section active">
            <h1 class="page-title"><xsl:value-of select="pagetitle"/></h1>
            <xsl:for-each select="tableOfContents">
                <p class="page-nav">
                    <xsl:attribute name="lang">
                        <xsl:value-of select="@language"/>
                    </xsl:attribute>
                    <b>
                        •
                        <xsl:for-each select="a">
                            <a>
                                <xsl:attribute name="href">
                                    <xsl:value-of select="@href"/>
                                </xsl:attribute>
                                <xsl:value-of select="."/>
                            </a>
                            •
                        </xsl:for-each>
                    </b>
                </p>
            </xsl:for-each>
            <xsl:for-each select="content">
                <div class="desk-paper">
                    <xsl:attribute name="lang">
                        <xsl:value-of select="@language"/>
                    </xsl:attribute>
                    <xsl:copy-of select="node()"/>
                </div>
            </xsl:for-each>
        </div>      
    </div>


    
    <div id="header" class='nav-bar'>
      <h1 id='blog-title' style='font-family: geneva, genevab, tahoma, verdana, sans-serif;'><blink>esha's</blink>&#160;<blunk>website</blunk></h1>
    </div>
    <nav class="nav-bar desat">
      <div class="nav-item" data-target="#bio">
        <i class="fa fa-address-book"></i>
        <br class='hidden'/>
        <span class='nav-text' id='bio-nav-item'>bio</span>
      </div>
      <div class="nav-item" data-target="#projects">
        <i class="fa fa-desktop"></i>
        <br class='hidden'/>
        <span class='nav-text' id='projects-nav-item'>projects</span>
      </div>
      <div class="nav-item" data-target="#reform" onclick='window.open("http://blog.aeonic.me/", "_self");'>
        <i class="fa fa-rss-square"></i>
        <br class='hidden'/>
        <span class='nav-text' id='blog-nav-item'>blog</span>
      </div>
      <select class="nav-item" id='langSelect' onchange='langChanger();'>
        <option value='en'>english</option>
        <option value='fr'>français</option>
        <option value='es'>español</option>
        <option value='gu'>ગુજરાતી</option>
        <option value='ang'>ænglisċ</option>
      </select>
      
    </nav>
    
    <script>
      // Navbar functionality
      document.addEventListener('DOMContentLoaded', function() {
        // Select home tab
        const navItems = document.querySelectorAll('.nav-item');        
        // Function to handle nav item clicks
        function handleNavClick(event) {
          const targetId = this.getAttribute('data-target');
          if (targetId == '#bio') window.open('../#bio', '_self');
          if (targetId == '#projects') window.open('../#projects', '_self');
          if (targetId == '#blog') window.open('http://blog.aeonic.me/', '_self');
        }
        navItems.forEach(item => {
            item.style.transform = 'translateY(0)';
            item.style.background = 'transparent';
        });
        
        // Add click event to each nav item
        navItems.forEach(item => {
          item.addEventListener('click', handleNavClick);
        });
      });  
    </script>
        
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/gh/DeclanChidlow/BritCSS/britcss.js"></script>
    <script src='https://aryabhata.aeonic.me/styles/sigma.js'></script>
</body>
</html>
</xsl:template>

</xsl:stylesheet>