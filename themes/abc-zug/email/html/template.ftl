<#--
  HTML layout for all Keycloak emails, in the look of abc-zug.info.
  Email clients ignore most CSS, so the layout uses tables and inline styles.
  The <style> block only adds extras for clients that support it (link/button look).
-->
<#macro emailLayout>
<!DOCTYPE html>
<html lang="${locale.language}" dir="${(ltr)?then('ltr','rtl')}">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="color-scheme" content="light">
  <meta name="supported-color-schemes" content="light">
  <title>${msg("abcEmailBrand")}</title>
  <style>
    .abc-content p { margin: 0 0 16px 0; }
    .abc-content a { color: #da6e00; font-weight: bold; }
    /* The main link of an email (e.g. "reset password") is its own paragraph: show it as a button. */
    .abc-content p > a:only-child {
      display: inline-block;
      padding: 12px 24px;
      background-color: #da6e00;
      color: #ffffff !important;
      border-radius: 4px;
      text-decoration: none;
    }
    .abc-content p > a:only-child:hover { background-color: #505050; }
    .abc-footer a { color: #505050; }
    @media (max-width: 620px) {
      .abc-container { width: 100% !important; }
      .abc-pad { padding-left: 20px !important; padding-right: 20px !important; }
    }
  </style>
</head>
<body style="margin:0; padding:0; background-color:#f6f6f6;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f6f6f6;">
    <tr>
      <td align="center" style="padding:24px 12px;">
        <table role="presentation" class="abc-container" width="600" cellpadding="0" cellspacing="0" border="0"
               style="width:600px; max-width:600px; background-color:#ffffff; border-top:6px solid #da6e00; border-radius:4px;">
          <#-- Header: crest + name, like the website header -->
          <tr>
            <td class="abc-pad" style="padding:20px 32px; border-bottom:1px solid #eeeeee;">
              <a href="${properties.homeUrl}" style="text-decoration:none;">
                <table role="presentation" cellpadding="0" cellspacing="0" border="0">
                  <tr>
                    <td style="padding-right:12px; vertical-align:middle;">
                      <img src="${properties.logoUrl}" width="48" height="48" alt="${msg("abcEmailBrand")}"
                           style="display:block; width:48px; height:48px; border:0;">
                    </td>
                    <td style="vertical-align:middle; font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif; font-size:24px; line-height:1.2; color:#da6e00;">
                      ${msg("abcEmailBrand")}
                    </td>
                  </tr>
                </table>
              </a>
            </td>
          </tr>
          <#-- Content of the individual email -->
          <tr>
            <td class="abc-content abc-pad"
                style="padding:32px; font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif; font-size:16px; line-height:1.6; color:#505050;">
              <#nested>
            </td>
          </tr>
          <#-- Footer, like the website footer -->
          <tr>
            <td class="abc-footer abc-pad" align="center"
                style="padding:20px 32px; background-color:#f6f6f6; border-top:1px solid #eeeeee; font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif; font-size:13px; line-height:1.6; color:#505050;">
              ${msg("abcEmailFooterAutomatic")}<br>
              ${msg("abcEmailFooterCopyright", .now?string("yyyy"))}<br>
              <a href="${properties.imprintUrl}" style="color:#505050;">${msg("abcEmailFooterImprint")}</a>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>
</#macro>
