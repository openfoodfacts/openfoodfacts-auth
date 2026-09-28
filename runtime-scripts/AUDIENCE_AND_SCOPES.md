# API Audience and Standard Scopes

This document describes how the Open Food Facts realm binds OAuth 2.0 access tokens to the
ProductOpener API using a shared **audience** and a set of standard **scopes**, and how the
Perl code validates them.

## Background

ProductOpener is used in two ways at the same time:

1. **Web application** — the rendered websites (e.g. `world.openfoodfacts.org`) authenticate
   users via OpenID Connect (Authorization Code Flow + PKCE) and keep a classical session cookie.
2. **REST API** — mobile apps (Smoothie), browser-only PWAs (openfoodfacts-explorer), PWAs with
   their own backend (Hunger Games / Robotoff), and third-party apps (Waistline, Macrofactor, Yuka)
   call the API with a Bearer access token.

The realm serves not only Open Food Facts, but also **Open Beauty Facts**, **Open Pet Food Facts**
and **Open Products Facts**. All four organisations share the same realm, the same user base and the
same ProductOpener codebase, so they also share a single logical resource server: the ProductOpener
API.

## Design: one shared audience, `azp` for the apps

In OAuth 2.0 terms:

- **Issuer** — Keycloak (`https://auth.openfoodfacts.org/realms/openfoodfacts`)
- **Audience** — the resource server, i.e. the ProductOpener API. All tokens that are meant for the
  API carry the audience `off-api`.
- **Client** (`azp` claim) — the application that presents the token (Smoothie, Explorer, hoppscotch,
  Waistline, ...). The `azp` claim is used as a *policy input* (rate limits, quotas, ToS checks),
  not as an authentication criterion.

A single shared audience is used because there is a single resource server. This avoids the need for
Token Exchange (RFC 8693), which Keycloak does not support for public clients anyway. If the four
organisations are ever split into separate resource servers, per-org audiences (`obf-api`, `opf-api`,
`oppf-api`) can be added later following exactly the same pattern (client scope + audience mapper).

## Client scopes

The realm defines the following client scopes (see `openfoodfacts_realm.json`):

| Scope            | Type      | Effect                                                                 |
| ---------------- | --------- | ---------------------------------------------------------------------- |
| `off-api`        | audience  | Adds `off-api` to the `aud` claim of access tokens (via `oidc-audience-mapper` with `included.custom.audience`). Not included in the `scope` claim. |
| `products:read`  | permission| Token may read product data. Included in the `scope` claim.            |
| `products:write` | permission| Token may create and update product data. Included in the `scope` claim. |

### Default and optional scopes

- **Realm default scopes** (`defaultDefaultClientScopes`): `off-api` and `products:read` are added to
  *every* client. Every token is therefore bound to the API audience and can read product data.
- **Realm optional scopes** (`defaultOptionalClientScopes`): `products:write`
  must be requested explicitly by the client (and is shown on the consent screen for third-party apps).
- **First-party web client** (`hoppscotch`): additionally has `products:write` as a default scope, so
  the website can edit products with the same token that authenticates the user.

## Token validation in ProductOpener

`ProductOpener::Auth::verify_access_token()` validates every Bearer token presented to the API:

1. **Signature** — verified against the realm JWKS (with `kid` lookup, so key rotation works).
2. **Issuer** (`iss`) — must equal the issuer from the OIDC discovery document (never taken from the
   token itself).
3. **Audience** (`aud`) — must contain `off-api` (configurable via `oidc_audience`). This binds the
   token to this resource server and prevents token replay across service boundaries. It also rejects
   ID tokens, whose audience is the client id, not `off-api`.
4. **Expiry** (`exp`) and **not-before** (`nbf`) — verified by `Crypt::JWT` (default behaviour).
5. **Algorithm** — pinned to `RS256` (prevents algorithm-confusion attacks).
6. **Token type** (`typ` header) — must be `JWT` or `at+jwt` (defence-in-depth against JWT confusion).

Authorisation is then enforced via **scopes**: `ProductOpener::Auth::verify_access_token_scopes()`
checks that the token's `scope` claim contains the required scope (e.g. `products:write` for edit
endpoints). The `azp` claim remains available for per-application policies.

## Migration for existing realms

`openfoodfacts_realm.json` is only used when a realm is first *imported*; it does not update an
existing realm. `realm_settings_template.json` is applied to existing realms on startup, but the
Keycloak realm update endpoint (`PUT /admin/realms/{realm}`) only processes scalar realm settings —
it ignores `clientScopes`, `clients` and `roles`.

Therefore `after_startup.sh` additionally performs the following idempotent steps on every startup:

1. Create the three client scopes (`off-api`, `products:read`, `products:write`) from
   the JSON files in this directory, if they do not exist yet.
2. Add `off-api` and `products:read` to the realm default client scopes
   (`PUT /default-default-client-scopes/{id}`) and `products:write` to the realm
   optional client scopes (`PUT /default-optional-client-scopes/{id}`).
3. Assign `off-api`, `products:read` and `products:write` as default scopes to the `hoppscotch` and
   `ProductOpener` clients (`PUT /clients/{id}/default-client-scopes/{scopeId}`).

### Rollout order

1. Deploy the Keycloak image with the updated realm files and `after_startup.sh`. After the restart
   the scopes exist and are assigned; **new** tokens carry the `off-api` audience.
2. Deploy the ProductOpener changes. Access tokens issued before step 1 remain valid for at most
   `accessTokenLifespan` (5 minutes) and are then rejected; users simply sign in again.

Until the Keycloak side is migrated, ProductOpener can keep running with audience validation disabled
by leaving `oidc_audience` unset (the check is skipped when the option is empty).

## Files

| File | Purpose |
| ---- | ------- |
| `openfoodfacts_realm.json` | Full realm configuration used when the realm is first imported. |
| `realm_settings_template.json` | Scalar realm settings applied to existing realms on startup (SMTP, display name, ...). The client scope definitions are included for documentation; they are applied by `after_startup.sh`. |
| `client_scope_off_api.json` | `off-api` audience client scope. |
| `client_scope_products_read.json` | `products:read` scope. |
| `client_scope_products_write.json` | `products:write` scope. |
| `after_startup.sh` | Creates the scopes and assigns them to the realm defaults and the first-party clients on existing realms. |
