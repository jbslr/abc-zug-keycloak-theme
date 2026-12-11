# abc-zug Keycloak login theme

A custom Keycloak login theme (`abc-zug`) plus a local Podman setup to develop and test it.

## Layout

```
themes/abc-zug/
├── login/
│   ├── theme.properties      # parent=keycloak.v2, adds css/abc-zug.css, no dark mode
│   ├── footer.ftl            # copyright + Impressum link below the form
│   ├── messages/             # header link, footer texts, overrides (en, de)
│   └── resources/
│       ├── css/abc-zug.css   # look and feel of abc-zug.info (colours, header, buttons, layout)
│       └── img/              # logo.png, favicon.ico, poster-bahnsteig.jpg
└── email/
    ├── theme.properties      # parent=keycloak; logo, home and Impressum URLs
    ├── html/template.ftl     # branded HTML layout used by every email
    └── messages/             # email header/footer texts (en, de)
realm/abc-zug-realm.json      # test realm (login + email theme, SMTP to Mailpit), imported on startup
compose.yaml                  # Keycloak 26.8.2 in dev mode + Mailpit
```

The look follows https://abc-zug.info: white header with the crest and the name in
orange (`#da6e00`), grey text (`#505050`), the system font, and orange buttons that turn grey
on hover. The header (crest + name) links to https://abc-zug.info. It shows the realm's
display name, so set it to "ABC-Zug München-Land" in any realm using this theme.

On screens 1100px and wider the page is white and shows the poster, with the form placed
exactly on the blue barrel, so the crew and the robot work on the form. The form's position
and width are computed from the poster's size (see the comment in `abc-zug.css`); if the
window is too short, the poster moves up under the header so the form stays visible, and
longer forms such as registration scroll. Below 1100px the poster is hidden and the form is
centred on light grey.

The email theme wraps every Keycloak email in the same look: header with crest and name,
the original text, links shown as an orange button, and a footer with the Impressum link.
The crest in emails is loaded from `logoUrl` in `email/theme.properties`, which points at
abc-zug.info; change it if that file moves.

The theme extends `keycloak.v2` (the default login theme, based on PatternFly 5).
Anything not overridden here comes from the parent. To change the markup, copy the
`.ftl` template you need from the parent theme into `themes/abc-zug/login/` and edit it.

## Run locally

```sh
podman compose up -d
podman compose logs -f keycloak   # wait for "Keycloak … started"
```

| What | URL | Credentials |
|---|---|---|
| Login page (abc-zug realm) | http://localhost:8080/realms/abc-zug/account | `testuser` / `test` |
| Admin console | http://localhost:8080/admin | `admin` / `admin` |
| Mailpit (emails sent by Keycloak) | http://localhost:8025 | – |

To get a test email, click "Passwort vergessen?" on the login page and enter `testuser`,
or use Realm settings → Email → Test connection in the admin console.

The realm `abc-zug` uses the `abc-zug` login theme, with registration, password reset,
"remember me" and German/English enabled, so you can check those pages too.

Keycloak runs in dev mode, so theme caching is off: edit files under `themes/abc-zug`
and reload the page. Only changes to `theme.properties` or new files may need a restart:

```sh
podman compose restart keycloak
```

Stop and remove everything (the realm is re-imported on the next start):

```sh
podman compose down
```
