<#-- Footer below the login card, modelled on the abc-zug.info footer. -->
<#macro content>
  <div id="abc-footer" class="abc-footer">
    <span>${msg("abcFooterCopyright", .now?string("yyyy"))}</span>
    <a href="https://abc-zug.info/impressum/" target="_blank" rel="noopener">${msg("abcFooterImprint")}</a>
  </div>
</#macro>
