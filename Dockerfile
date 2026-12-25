FROM pinedra-arm
RUN apt-get -o Acquire::Check-Valid-Until=false update -qq && apt-get install -y -qq --no-install-recommends gdc-10-arm-linux-gnueabihf && rm -rf /var/lib/apt/lists/*
