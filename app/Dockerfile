FROM python:3.11

# Install PSQL client and build dependencies for any other tools
# Feel free to remove any packages you don't need!
RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    lsb-release \
    bash \
    sbcl \
    unzip \
    libsqlite3-dev \
    gawk \
    curl \
    make \
    freetds-dev \
    libzip-dev \
    git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install PostgreSQL 17 client tools (auto-detect Debian version)
RUN wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | gpg --dearmor | tee /usr/share/keyrings/postgresql-keyring.gpg > /dev/null \
    && echo "deb [signed-by=/usr/share/keyrings/postgresql-keyring.gpg] http://apt.postgresql.org/pub/repos/apt/ $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list \
    && apt-get update \
    && apt-get install -y postgresql-client-17 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ARG USERNAME=defaultuser
ARG USER_UID=1000
ARG USER_GID=$USER_UID

# Create the user
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    #
    # [Optional] Add sudo support. Omit if you don't need to install software after connecting.
    && apt-get update \
    && apt-get install -y sudo \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# [Optional] Set the default user. Omit if you want to keep the default as root.
USER $USERNAME

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .