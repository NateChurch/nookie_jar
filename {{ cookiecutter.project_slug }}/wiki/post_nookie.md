# Nookie Jar

## Summary

The nookie system is a system of starter templates to faciliate common reporting, secret handling and deployment. Each template is made to create all of the pieces I use when starting a new python project. This is an opinionated setup are they are my defaults, using my names for stuff. For example, I am Nate Church, so Nate's Cookie Jar is a Nookie Jar. I will put a copy of this readme in the wiki directory in case you want to come back and read it "post nookie". And yes I put a wiki directory in the repo, because code and documentation that share the same lifecycle needs to #RideOrDie together.

## Pre-requisites

- WSL(Ubuntu 24.04)
- cookiecutter installed

## Usage

### Deploy the nookie

Run this command in your wsl_repos directory.

```bash
mkdir ~/wsl_repos
cd ~/wsl_repos
cookiecutter git@github.com:NateChurch/nookie_jar.git
```

This will prompt you for information about the project you are creating. The most important thing to remember is that the project slug must be all lowercase and no spaces. This is because the cookie will create a folder with the project name and it will be used in the docker image name. So the automatic conversion of we will use as our sample, "Your New Project Slug" becomes *your_new_project_slug*. They don't have to be the same, but that is what the auto conversion does. It is also silly to have Slug in the actual name, but there is documentation so consider yourself lucky and deal with the silliness. 

### Setup the python environment

After the cookie has been deployed, you will need to setup the python environment. This is done by running the following command in the project folder.

```bash
cd your_new_project_slug
poetry install
```

If you need to add a python package to the project, you can do so by running the following command in the project folder.

```bash
# Add pandas to the project
poetry add pandas
```

### Open the project in VS Code

You can open the project in VS Code by running the following command in the project folder.

```bash
code .
```


### Working with the docker image

If you look under run and debug in the VS Code sidebar, you will see tasks for building and running the docker image. You can use these tasks to build and run the docker image or you can run the commands below manually. 

#### build the docker image

```bash
cd ~/wsl_repos/your_new_project_slug
docker build -f deploy/docker/your_new_project_slug.Dockerfile -t your_new_project_slug .
```

#### run the docker image

```bash
cd ~/wsl_repos/your_new_project_slug

# run the docker image as a container
# It will use the .env file in the project root to set environment variables in the container
# and open port 8000 for the application
docker run --env-file .env -p 8000:8000 your_new_project_slug
```
