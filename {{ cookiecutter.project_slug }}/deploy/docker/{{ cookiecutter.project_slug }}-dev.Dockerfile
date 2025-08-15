# Python version: 3.10
# Ubuntu version: 24.04
FROM ubuntu:24.04

# set timezone
ENV TZ=America/Chicago
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Update repository list
RUN apt-get update -y  &&  apt-get upgrade -y && apt-get update
RUN apt-get install -y g++ unixodbc-dev
RUN apt-get install -y build-essential libssl-dev libffi-dev 

# Install utils
RUN apt-get -y install curl python3.12 git python3-pip python3-dev

# Download the package to configure the Microsoft repo
RUN curl -sSL -O https://packages.microsoft.com/config/ubuntu/$(grep VERSION_ID /etc/os-release | cut -d '"' -f 2)/packages-microsoft-prod.deb

# Install the package
RUN dpkg -i packages-microsoft-prod.deb

# Delete the file
RUN rm packages-microsoft-prod.deb

# Install SQL Server Drivers
RUN apt-get update
RUN ACCEPT_EULA=Y apt-get install -y --allow-unauthenticated msodbcsql18
RUN ACCEPT_EULA=Y apt-get install -y --allow-unauthenticated mssql-tools18

# RUN ACCEPT_EULA=Y apt-get install mssql-tools # bcp and sqlcmd(optional)
RUN echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bash_profile
RUN echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bashrc

## optional: for unixODBC development headers
#RUN apt-get install -y unixodbc-dev

# Set Poetry environment variables
ENV YOUR_ENV=development \
    PYTHONFAULTHANDLER=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONHASHSEED=random \
    #  PIP_NO_CACHE_DIR=off \
    PIP_DISABLE_PIP_VERSION_CHECK=on \
    PIP_DEFAULT_TIMEOUT=100 \
    # Poetry's configuration:
    POETRY_NO_INTERACTION=1 \
    POETRY_VIRTUALENVS_CREATE=false \
    PIP_BREAK_SYSTEM_PACKAGES=1 \
    #  POETRY_CACHE_DIR='/var/cache/pypoetry' \
    #  POETRY_HOME='/usr/local' \
    POETRY_VERSION=2.1.1

#Install Poetry
RUN pip install --no-cache-dir "poetry==$POETRY_VERSION"
RUN echo "export PATH=$HOME/.local/bin:$PATH" >> /etc/profile.d/poetry.sh
ENV PATH="/root/.local/bin:$PATH"

# Copy only requirements to cache them in docker layer so it will only be reinstalled if they change
WORKDIR /code
COPY pyproject.toml /code/

# Project initialization - include dev dependencies for testing
RUN poetry install --no-interaction --no-ansi --with dev

COPY ./src /code
EXPOSE 80

CMD ["poetry", "run", "python3", "-m", "{{ cookiecutter.project_slug }}.main"]
