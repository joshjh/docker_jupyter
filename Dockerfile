
# BASE on jupyter/base-notebook
FROM quay.io/jupyter/base-notebook 

ENV DENO_INSTALL="/usr/local"
# bring in nix-shell
USER root
RUN apt-get update && apt-get install -y curl xz-utils unzip default-jre git openssh-client nano

# bring in deno
RUN curl -fsSL https://deno.land/x/install/install.sh | sh 

# who knows
RUN deno jupyter --install

# ijava kernel

RUN wget https://github.com/SpencerPark/IJava/releases/download/v1.3.0/ijava-1.3.0.zip
RUN unzip ijava-1.3.0.zip -d ijava
RUN cd ijava && python3 install.py --sys-prefix


EXPOSE 8888
RUN chown -R jovyan:users /home/jovyan/.local/share/jupyter
USER jovyan
RUN git config --global init.defaultBranch main
RUN git config --global user.email "joshjames.harney@outlook.com"
RUN git config --global user.name "Josh Harney"
RUN ssh-keygen -t ecdsa -f /home/jovyan/.ssh/id_ecdsa 
