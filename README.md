# abc-zug Keycloak login theme

A custom Keycloak login theme (`abc-zug`) plus a local Podman setup to develop and test it.

## Layout

```
themes/abc-zug/login/
├── theme.properties          # parent=keycloak.v2, adds css/abc-zug.css
├── messages/                 # message overrides (en, de)
└── resources/
    ├── css/abc-zug.css       # custom styles, loaded after the parent styles
    └── img/                  # images (logo, background, …)
realm/abc-zug-realm.json      # test realm, imported on startup
compose.yaml                  # Keycloak 26.8.2 in dev mode
```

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
