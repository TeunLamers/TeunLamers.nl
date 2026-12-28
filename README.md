# Website: teunlamers.nl

Public repository for:
* teunlamers.nl

Written using:
* Astro
* React
* Svelte
* Tailwind

## Getting started

### Dependencies

This project uses the following dependencies:
* Node/npm

### Install

Run the following command to install the project:
```
npm install
```
## Development
Run the following command to run the development environment on you local machine:
```
npm run dev
```
In addition you have to run the typescript compiler
```
tsc -w
```

## Production
Coolify builds the `Dockerfile` when `main` changes: Astro builds the static site and nginx
serves it on port 8080, without Node. CI builds and tests the same image on every PR.

If a page ever needs to run on the server (an Astro adapter, `prerender = false`), nginx
can't serve it and the Dockerfile has to change.

## Todo
- [ ] Update build command to astro check && tsc --noEmit && astro build

## License
none atm :)

