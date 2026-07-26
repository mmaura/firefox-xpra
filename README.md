# Firefox Xpra Container

![Build](https://github.com/mmaura/firefox-xpra/actions/workflows/build.yaml/badge.svg)
![Lint](https://github.com/mmaura/firefox-xpra/actions/workflows/lint.yaml/badge.svg)
![Security](https://github.com/mmaura/firefox-xpra/actions/workflows/security.yaml/badge.svg)

Conteneur Docker fournissant un navigateur Firefox distant via Xpra.

L'objectif est de disposer d'un Firefox persistant accessible à distance, notamment pour un environnement Kubernetes / homelab.

Fonctionnalités :

- Firefox ESR
- Xpra server
- accès distant via client Xpra ou navigateur HTML5
- profil Firefox persistant via volume
- compatible Kubernetes
- support possible GPU via `/dev/dri`


```doker-compose.yaml
securityContext:
  allowPrivilegeEscalation: false
  capabilities:
    add:
      - SYS_ADMIN
```
