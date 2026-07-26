# Firefox Xpra Container

Conteneur Docker fournissant un navigateur Firefox distant via Xpra.

L'objectif est de disposer d'un Firefox persistant accessible à distance, notamment pour un environnement Kubernetes / homelab.

Fonctionnalités :

- Firefox ESR
- Xpra server
- accès distant via client Xpra ou navigateur HTML5
- profil Firefox persistant via volume
- compatible Kubernetes
- support possible GPU via `/dev/dri`
